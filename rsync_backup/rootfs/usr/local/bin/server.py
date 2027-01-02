#!/usr/bin/env python3
"""Web page and scheduler for backup.sh. Settings: /config/config.yaml. History: /config/logs/<job>."""

import json
import os
import re
import shutil
import signal
import subprocess
import threading
import time
from datetime import datetime, timedelta
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

import yaml

CONFIG = "/config/config.yaml"
LOGS = "/config/logs"
PAGE = "/usr/share/rsync_backup/index.html"
SUPERVISOR = "172.30.32.2"  # the only client: Home Assistant's ingress
PORT = 8099
LOG_SHOWN = 200_000  # bytes
KEEP_LOGS = 60
DRY_RUN_LOG = "dry-run.log"
DAYS = ["mon", "tue", "wed", "thu", "fri", "sat", "sun"]
# rsync's options for a job: name, ticked by default, text and note for the page
OPTIONS = [
    ("delete", True, "Delete what was deleted in the source", "Otherwise deleted files stay in the copy"),
    ("backup", True, "Keep deleted and replaced files in _deleted", "Otherwise they are erased for good"),
    ("links", True, "Copy symbolic links", "Otherwise links are left out"),
    ("hard-links", True, "Keep hard links", "Otherwise each name becomes a full copy"),
    ("times", True, "Keep the dates of files", "Otherwise every file is copied again each time, and the old copy goes to _deleted"),
    ("perms", True, "Keep permissions", "Untick for exFAT and NTFS disks"),
    ("owner", True, "Keep the owner", "Untick for exFAT and NTFS disks"),
    ("group", True, "Keep the group", "Untick for exFAT and NTFS disks"),
    ("devices", True, "Copy device and special files", "Rarely found outside system folders"),
    ("acls", False, "Keep access lists (ACL)", "Finer permissions, if your disks use them"),
    ("xattrs", False, "Keep extended attributes", "Extra details that some programs store with a file"),
    ("numeric-ids", False, "Keep owner and group numbers", "Doesn't look them up by name"),
    ("checksum", False, "Compare the content of files", "Reads both disks completely: very slow"),
    ("update", False, "Keep newer files of the copy", "A file is not replaced by an older one"),
    ("ignore-existing", False, "Copy only new files", "Never replaces a file of the copy"),
    ("one-file-system", False, "Stay on one disk", "Leaves out other disks mounted inside a folder"),
]
RSYNC_FLAGS = {name: f"--{name}" for name, *_ in OPTIONS} | {"devices": "--devices --specials"}
FIRST_JOB = "Backup"  # the job of a config.yaml written before there were several
DEFAULTS = {
    "name": FIRST_JOB,
    "source": "/mnt/NAS",
    "destination": "/mnt/BACKUP",
    "folders": [],
    "exclude": [],
    "options": [name for name, ticked, *_ in OPTIONS if ticked],
    "schedule": {"days": [], "time": "03:00"},
    "run_at_start": False,
    "keep_deleted_days": 0,
}
HEADER = "# Written by the add-on's page. You can also edit it by hand, comments are not kept.\n"


class ConfigError(ValueError):
    """A message for the user."""


def usable(path):
    """A path inside the source that can be written in config.yaml and given to backup.sh."""
    try:
        path.encode()
    except UnicodeEncodeError:  # a name that is not UTF-8
        return False
    return not re.search(r"[\x00-\x1f\x7f]", path) and not {"", ".", ".."} & set(path.split("/"))


def check_config(raw):
    """Return the list of jobs, complete and valid, or raise ConfigError."""
    if not isinstance(raw, dict):
        raise ConfigError("the file must be a list of settings")
    if "jobs" not in raw:  # before 1.3.0: the settings of one job
        if unknown := set(raw) - (set(DEFAULTS) - {"name", "options"}):
            raise ConfigError(f"unknown setting: {', '.join(sorted(map(str, unknown)))}")
        raw = {"jobs": [raw]}
    if set(raw) != {"jobs"} or not isinstance(raw["jobs"], list) or not raw["jobs"]:
        raise ConfigError("the file must have a list of jobs and nothing else")
    jobs = []
    for job in raw["jobs"]:
        try:
            jobs.append(check_job(job))
        except ConfigError as error:
            name = job.get("name") if isinstance(job, dict) else None
            raise ConfigError(f"{name}: {error}" if name and len(raw["jobs"]) > 1 else str(error)) from error
    names = [job["name"] for job in jobs]
    if len(set(names)) < len(names):
        raise ConfigError("two jobs have the same name")
    check_overlaps(jobs)
    return jobs


def inside(path, other):
    """One of the two contains the other. Both end with a slash. exFAT and NTFS ignore the case."""
    path, other = path.casefold(), other.casefold()
    return path.startswith(other) or other.startswith(path)


def check_overlaps(jobs):
    """A job deletes what is not in its source: refuse when that is the work of another job."""
    done, bins = [], []
    for job in jobs:
        source, destination = (os.path.realpath(job[key]) for key in ("source", "destination"))
        if job["folders"]:
            bins.append((job["name"], os.path.join(destination, "_deleted") + "/"))
        for folder in job["folders"]:
            original = os.path.realpath(os.path.join(source, folder)) + "/"  # it can be a link
            copy = os.path.join(destination, folder) + "/"
            for name, _, other_copy in done:
                if name != job["name"] and inside(copy, other_copy):
                    raise ConfigError(f"{name} and {job['name']} both copy to {copy[:-1]}: choose another destination or untick the folder in one of them")
            done.append((job["name"], original, copy))
    for name, _, copy in done:
        for other, folder in bins:
            if inside(copy, folder):
                raise ConfigError(f"{name} copies to {copy[:-1]}, where {other} keeps deleted files: choose another destination")
    for first in done:
        # Follow the copy from job to job: it must not come back to where it started
        chains, seen = [[first]], {first}
        for chain in chains:
            if len(chain) > 1 and inside(chain[-1][2], first[1]):
                names = list(dict.fromkeys(name for name, *_ in chain))
                raise ConfigError(f"{', '.join(names[:-1])} and {names[-1]} copy {first[1][:-1]} back to where it comes from: each would delete the new files of the other")
            for link in done:
                if link not in seen and inside(chain[-1][2], link[1]):
                    seen.add(link)
                    chains.append([*chain, link])


def check_job(raw):
    if not isinstance(raw, dict):
        raise ConfigError("each job must be a list of settings")
    unknown = set(raw) - set(DEFAULTS)
    if unknown:
        raise ConfigError(f"unknown setting: {', '.join(sorted(map(str, unknown)))}")
    config = {**DEFAULTS, **raw}

    # Also the name of the folder with its logs
    name = config["name"]
    if not isinstance(name, str) or not name.isprintable() or "/" in name or name.startswith(".") or name != name.strip() or not 0 < len(name) <= 40:
        raise ConfigError("the name of a job must have 1 to 40 characters, without / and not starting with a dot")

    for key in ("source", "destination"):
        path = config[key]
        if not isinstance(path, str) or not path.isprintable() or not path.startswith("/") or os.path.normpath(path) in ("/", "//"):
            raise ConfigError(f"{key} must be a full path, such as {DEFAULTS[key]}")
        config[key] = os.path.normpath(path)
    source, destination = (os.path.realpath(config[key]) + "/" for key in ("source", "destination"))
    if source.startswith(destination) or destination.startswith(source):
        raise ConfigError("source and destination must not be inside each other")

    folders = config["folders"]
    if not isinstance(folders, list) or not all(isinstance(name, str) for name in folders):
        raise ConfigError("folders must be a list of names")
    for name in folders:
        parts = name.split("/")
        if not name.isprintable() or {"", ".", ".."} & set(parts) or parts[0] == "_deleted":
            raise ConfigError(f"this folder name cannot be used: {name!r}")
        if any(name.startswith(other + "/") for other in folders):
            raise ConfigError(f"{name} is already part of another folder of the list")
    config["folders"] = list(dict.fromkeys(folders))

    exclude = config["exclude"]
    if not isinstance(exclude, list) or not all(isinstance(path, str) and usable(path) for path in exclude):
        raise ConfigError("exclude must be a list of files and folders, such as Photos/cache")
    for path in exclude:
        if any((name + "/").startswith(path + "/") for name in folders):
            raise ConfigError(f"{path} is in exclude, but a folder to copy is the same or inside it")
    config["exclude"] = sorted(set(exclude))
    if len("\n".join(exclude).encode()) > 100_000:  # Linux's limit for one variable is 128 kB
        raise ConfigError("too many files are excluded one by one: exclude their folder instead")

    options, known = config["options"], [name for name, *_ in OPTIONS]
    if not isinstance(options, list) or not all(name in known for name in options):
        raise ConfigError(f"options must be a list of: {', '.join(known)}")
    config["options"] = [name for name in known if name in options]

    schedule = config["schedule"]
    if not isinstance(schedule, dict) or set(schedule) - {"days", "time"}:
        raise ConfigError("schedule must have days and time")
    schedule = {**DEFAULTS["schedule"], **schedule}
    # Unquoted, YAML reads 13:30 as the number 810
    if isinstance(schedule["time"], int):
        schedule["time"] = "%02d:%02d" % divmod(schedule["time"], 60)
    if not re.fullmatch(r"([01]\d|2[0-3]):[0-5]\d", str(schedule["time"])):
        raise ConfigError('the time must look like "03:00"')
    if not isinstance(schedule["days"], list) or not all(day in DAYS for day in schedule["days"]):
        raise ConfigError(f"days must be a list of: {', '.join(DAYS)}")
    schedule["days"] = [day for day in DAYS if day in schedule["days"]]
    config["schedule"] = schedule

    if not isinstance(config["run_at_start"], bool):
        raise ConfigError("run_at_start must be true or false")
    days = config["keep_deleted_days"]
    if isinstance(days, bool) or not isinstance(days, int) or not 0 <= days <= 3650:
        raise ConfigError("keep_deleted_days must be a number from 0 to 3650")
    return config


def load_config():
    try:
        with open(CONFIG, encoding="utf-8") as file:
            return check_config(yaml.safe_load(file) or {})
    except FileNotFoundError:
        return check_config({})
    except ConfigError:
        raise
    except (OSError, ValueError, yaml.YAMLError) as error:  # ValueError: not UTF-8, or a date that does not exist
        raise ConfigError(f"cannot read the file: {error}") from error


def find_job(jobs, name):
    for job in jobs:
        if job["name"] == name:
            return job
    raise ConfigError(f"there is no job named {name}")


def save_config(jobs):
    with open(CONFIG + ".tmp", "w", encoding="utf-8") as file:
        file.write(HEADER)
        yaml.safe_dump({"jobs": jobs}, file, sort_keys=False, allow_unicode=True)
    os.replace(CONFIG + ".tmp", CONFIG)


def next_run(config, now):
    schedule = config["schedule"]
    hour, minute = map(int, schedule["time"].split(":"))
    for offset in range(8):
        day = now + timedelta(days=offset)
        moment = day.replace(hour=hour, minute=minute, second=0, microsecond=0)
        if moment > now and DAYS[moment.weekday()] in schedule["days"]:
            return moment
    return None


def update_jobs(name, before, job):
    """Add a job (no name), change one, or delete it (no job)."""
    with backup.lock:
        jobs = load_config()
        if name is None:
            new = check_config({"jobs": [*jobs, job]})
            save_config(new)
        else:
            index = jobs.index(find_job(jobs, name))
            if before != jobs[index]:
                raise ConfigError("these settings were changed elsewhere in the meantime. Undo shows the new ones")
            new = check_config({"jobs": [*jobs[:index], *([job] if job else []), *jobs[index + 1 :]]})
            new_name = new[index]["name"] if job else None
            if backup.state and backup.state["job"] == name and new_name != name:
                raise ConfigError("wait until the backup of this job has finished")
            if new_name and new_name != name:
                rename_logs(name, new_name)
                try:
                    save_config(new)
                except OSError:
                    rename_logs(new_name, name)
                    raise
                if name in scheduler.plan:
                    scheduler.plan[new_name] = scheduler.plan.pop(name)
            else:
                save_config(new)
                if not job:
                    shutil.rmtree(os.path.join(LOGS, name), ignore_errors=True)
                    forget(name)
        scheduler.update(new, datetime.now())


def rename_logs(name, new_name):
    old, new = os.path.join(LOGS, name), os.path.join(LOGS, new_name)
    if os.path.isdir(old):
        try:
            os.rename(old, new)
        except OSError as error:
            raise ConfigError(f"cannot move the logs to logs/{new_name}: {error.strerror}") from error
    forget(name)
    forget(new_name)


def forget(job):
    for path in [path for path in parsed if os.path.dirname(path) == os.path.join(LOGS, job)]:
        parsed.pop(path, None)


def adopt_logs(job):
    """Before 1.3.0 there was one job, and its logs had no folder."""
    for name in [*history(LOGS), DRY_RUN_LOG]:
        if os.path.isfile(os.path.join(LOGS, name)):  # a job can have the name of a log
            os.makedirs(os.path.join(LOGS, job), exist_ok=True)
            os.replace(os.path.join(LOGS, name), os.path.join(LOGS, job, name))


def days_to_keep(jobs, job):
    """Jobs with the same destination share its _deleted folder: the one that keeps the longest decides."""
    folder = os.path.realpath(job["destination"]).casefold()  # as in inside()
    days = [other["keep_deleted_days"] for other in jobs if os.path.realpath(other["destination"]).casefold() == folder]
    return 0 if 0 in days else max(days)


class Backup:
    """The one backup that can run at a time."""

    def __init__(self):
        self.lock = threading.RLock()
        self.process = None
        self.state = None

    def start(self, jobs, config, folders, dry_run=False):
        if not folders:
            raise ConfigError("no folder is selected")
        with self.lock:
            if self.state:
                raise ConfigError("a backup is already running")
            job = config["name"]
            os.makedirs(os.path.join(LOGS, job), exist_ok=True)
            name = DRY_RUN_LOG if dry_run else f"backup_{datetime.now():%Y-%m-%d_%H%M%S}.log"
            command = ["backup.sh", config["source"], config["destination"], str(days_to_keep(jobs, config)), *folders]
            options = " ".join(RSYNC_FLAGS[name] for name in config["options"])
            self.process = subprocess.Popen(
                command,
                stdin=subprocess.DEVNULL,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                env={**os.environ, "DRY_RUN": str(dry_run).lower(), "EXCLUDE": "\n".join(config["exclude"]), "OPTIONS": options},
                start_new_session=True,
            )
            # Filled while the backup runs: a dry run can write a very long log
            parsed[os.path.join(LOGS, job, name)] = Result(name)
            self.state = {"job": job, "log": name, "dry_run": dry_run, "folders": folders, "folder": "", "progress": None}
            print(f"{'Dry run' if dry_run else 'Backup'} of {job} started: {', '.join(folders)}", flush=True)
            threading.Thread(target=self.follow, daemon=True).start()

    def follow(self):
        """Write the output to the log, except the progress lines."""
        process, state, last = self.process, self.state, ""
        folder = os.path.join(LOGS, state["job"])
        try:
            with open(os.path.join(folder, state["log"]), "wb") as log:
                pending = b""
                while chunk := process.stdout.read1(65536):
                    *lines, pending = re.split(rb"[\r\n]", pending + chunk)
                    for line in lines:
                        last = self.read_line(line, log, state) or last
                    log.flush()
                last = self.read_line(pending, log, state) or last
        except OSError as error:
            print(f"Cannot write the log: {error}", flush=True)
            self.stop()
        finally:
            process.stdout.close()
            process.wait()
            print(f"{state['job']}: {last or 'Backup interrupted'}", flush=True)
            with self.lock:
                self.process = self.state = None
                for old in history(folder)[KEEP_LOGS:]:
                    os.remove(os.path.join(folder, old))

    @staticmethod
    def read_line(line, log, state):
        text = line.decode("utf-8", "replace")
        if progress := PROGRESS.match(text):
            copied, speed, listing, left, total = progress.groups()
            # While a file is copied, rsync leaves out the counters: keep the last ones
            files = {key: (state["progress"] or {}).get(key) for key in ("checked", "total")}
            if total:
                files["checked"] = int(total) - int(left)
                files["total"] = int(total) if listing == "to" else None  # "ir": still listing the files
            state["progress"] = {"copied": copied, "speed": speed, **files}
            return None
        if not text.strip():
            return None
        if header := HEADING.match(text):
            state.update(folder=header[1], progress=None)
        parsed[os.path.join(LOGS, state["job"], state["log"])].read(text)
        log.write(line + b"\n")
        return text if text.startswith("Finished") else None

    def stop(self):
        with self.lock:
            if self.process:
                try:
                    os.killpg(self.process.pid, signal.SIGTERM)
                except ProcessLookupError:
                    pass


HEADING = re.compile(r"=== (.*) \((\d{4}-\d\d-\d\d \d\d:\d\d:\d\d)\) ===$")
RSYNC_ERROR = re.compile(r"rsync(?: error)?: (.*?)(?: at \S+\(\d+\) .*)?$")
PROGRESS = re.compile(r"\s+(\S+)\s+\d+%\s+(\S+)\s+[\d:]+(?: \(xfr#\d+, (ir|to)-chk=(\d+)/(\d+)\))?")
OTHER_CHANGE = re.compile(r"[ch.][fdLDS]\S{9} ")  # date, permissions, link or new folder
STATS = {
    "copied": re.compile(r"Total transferred file size: (\S+)"),
    "size": re.compile(r"Total file size: (\S+)"),
    "files": re.compile(r"Number of regular files transferred: (\S+)"),
    "deleted": re.compile(r"Number of deleted files: (\S+)"),
}
backup = Backup()
parsed = {}


def history(folder):
    """Names of the backup logs in a folder, newest first."""
    try:
        return sorted((name for name in os.listdir(folder) if re.fullmatch(r"backup_[\d_-]+\.log", name)), reverse=True)
    except FileNotFoundError:
        return []


class Result(dict):
    """What one log says about its backup."""

    def __init__(self, name):
        super().__init__(log=name, finished=None, status="stopped", error="", folders={})
        self.folder, self.current, self.reason = "", {}, ""

    def read(self, line):
        # A dry run lists each change, there can be millions. Copied and deleted files are in the statistics
        if line.startswith((">", "<", "*")):
            return
        if OTHER_CHANGE.match(line):
            self.current["other"] = self.current.get("other", 0) + 1
            return
        if match := HEADING.match(line):
            self.folder, self.current, self.reason = match[1], {"started": match[2], "result": "stopped", "message": ""}, ""
            self["folders"][self.folder] = self.current
        elif (match := RSYNC_ERROR.match(line)) and "Broken pipe" not in line:  # that one is a consequence
            self.reason = self.reason or match[1]
        elif line.startswith("ERROR "):
            self["error"] = line[6:]
            self.current.update(result="failed", message=line[6:])
        elif match := re.match(r"(OK|SKIP|FAILED) (.*)", line):
            message = match[2].removeprefix(self.folder).removeprefix(": ")
            if match[1] == "FAILED" and self.reason:
                message = self.reason
            self.current.update(result=match[1].lower(), message=message)
        elif match := re.match(r"Finished at (.*), status (\d+)", line):
            self["finished"] = match[1]
            self["status"] = "ok" if match[2] == "0" else "failed"
        else:
            for key, pattern in STATS.items():
                if match := pattern.match(line):
                    self.current[key] = match[1]


def read_log(path):
    """Results in one log. Finished logs do not change, so each is read once."""
    if path not in parsed:
        result = Result(os.path.basename(path))
        with open(path, encoding="utf-8", errors="replace") as file:
            for line in file:
                result.read(line.rstrip("\n"))
        parsed.setdefault(path, result)
    return parsed[path]


def latest(folder, running, runs):
    """The backup or dry run that runs, or ran last."""
    if running:
        name = running["log"]
    else:
        names = [run["log"] for run in runs[:1]]
        if os.path.exists(os.path.join(folder, DRY_RUN_LOG)):
            names.append(DRY_RUN_LOG)
        if not names:
            return None
        name = max(names, key=lambda name: os.path.getmtime(os.path.join(folder, name)))
    return {**read_log(os.path.join(folder, name)), "dry_run": name == DRY_RUN_LOG}


def disk(path, *system):
    try:
        usage = os.statvfs(path)
        return {
            "mounted": os.stat(path).st_dev not in [os.stat(other).st_dev for other in ("/", *system)],
            "total": usage.f_blocks * usage.f_frsize,
            "free": usage.f_bavail * usage.f_frsize,
        }
    except OSError:
        return {"mounted": False, "total": 0, "free": 0}


def subfolders(path):
    try:
        with os.scandir(path) as entries:
            return sorted(e.name for e in entries if e.is_dir() and e.name.isprintable() and e.name != "lost+found")
    except OSError:
        return []


def browse(job, path):
    """Content of a folder of the source, folders first. rsync copies links as links, so they count as files."""
    if not isinstance(path, str) or not usable(path):
        raise ConfigError("this folder cannot be opened")
    try:
        with os.scandir(os.path.join(find_job(load_config(), job)["source"], path)) as entries:
            found = [(not entry.is_dir(follow_symlinks=False), entry.name) for entry in entries]
    except OSError as error:
        raise ConfigError(f"cannot open {path}: {error.strerror}") from error
    shown = sorted((item for item in found if usable(item[1])), key=lambda item: (item[0], item[1].lower()))
    return {"entries": [{"name": name, "folder": not file} for file, name in shown], "hidden": len(found) - len(shown)}


def disks():
    """The disks that are mounted in /mnt, to choose from."""
    return [path for path in (f"/mnt/{name}" for name in subfolders("/mnt")) if disk(path)["mounted"]]


def get_state(name):
    """What the page of a job shows. Without a known name, the first job."""
    try:
        jobs = load_config()
    except ConfigError as problem:
        active = backup.state  # it can still be stopped
        return {"error": str(problem), "running": active and {"job": active["job"], "log": active["log"]}}
    config = next((job for job in jobs if job["name"] == name), jobs[0])
    name, folder = config["name"], os.path.join(LOGS, config["name"])
    active = backup.state
    running = active if active and active["job"] == name else None
    runs = [read_log(os.path.join(folder, log)) for log in history(folder)]
    last = {}
    for run in runs:
        for copied, result in list(run["folders"].items()):
            last.setdefault(copied, {**result, "log": run["log"]})
    moment = scheduler.plan.get(name, {}).get("next")
    available = subfolders(config["source"])
    nested = [path for path in config["folders"] if "/" in path and os.path.isdir(f"{config['source']}/{path}")]
    return {
        "error": "",
        "jobs": [{"name": job["name"], "status": job_status(job["name"], active)} for job in jobs],
        "config": config,
        "running": running,
        "busy": active["job"] if active and not running else "",
        "next": moment.strftime("%Y-%m-%d %H:%M") if moment else None,
        "waiting": bool(moment and moment <= datetime.now()),
        "disks": disks(),
        "options": [[*option, RSYNC_FLAGS[option[0]]] for option in OPTIONS],
        "available": available + nested,
        "source": disk(config["source"]),
        "destination": disk(config["destination"], "/config"),
        "last": last,
        "latest": latest(folder, running, runs),
        "runs": [{key: run[key] for key in ("log", "finished", "status", "error")} for run in runs],
    }


def job_status(name, active):
    """Of the last backup, not of a dry run."""
    if active and active["job"] == name:
        return "running"
    folder = os.path.join(LOGS, name)
    logs = history(folder)
    return read_log(os.path.join(folder, logs[0]))["status"] if logs else ""


class Scheduler(threading.Thread):
    def __init__(self):
        super().__init__(daemon=True)
        self.plan = {}  # for each job, its schedule and its next backup

    def run(self):
        shown = ""
        while True:
            problem = ""
            try:
                self.tick(datetime.now())
            except Exception as error:  # the schedule must survive anything
                problem = f"No scheduled backup: {error}"
            if problem and problem != shown:
                print(problem, flush=True)
            shown = problem
            time.sleep(10)

    def update(self, jobs, now):
        plan = {job["name"]: self.plan.get(job["name"]) for job in jobs}
        for job in jobs:
            if not plan[job["name"]] or plan[job["name"]]["schedule"] != job["schedule"]:
                plan[job["name"]] = {"schedule": job["schedule"], "next": next_run(job, now)}
        self.plan = plan

    def tick(self, now):
        with backup.lock:
            # With an error in the file the plan stays: what was due runs once it is fixed
            jobs = load_config()
            self.update(jobs, now)
            plan = self.plan
            # One at a time, the one that has waited the longest first
            due = [job for job in jobs if (moment := plan[job["name"]]["next"]) and moment <= now]
            if due and not backup.state:
                job = min(due, key=lambda job: plan[job["name"]]["next"])
                plan[job["name"]]["next"] = next_run(job, now)
                backup.start(jobs, job, job["folders"])


scheduler = Scheduler()


def log_text(job, name):
    folder = os.path.join(LOGS, job)
    if name != DRY_RUN_LOG and name not in history(folder):
        raise ConfigError("no such log")
    try:
        with open(os.path.join(folder, name), "rb") as file:
            text = ""
            if file.seek(0, os.SEEK_END) > LOG_SHOWN:
                file.seek(-LOG_SHOWN, os.SEEK_END)
                file.readline()  # the rest of a cut line
                text = f"Only the end of this log is shown. All of it: logs/{job}/{name} in the add-on's config folder\n…\n"
            else:
                file.seek(0)
            return text + file.read().decode("utf-8", "replace")
    except FileNotFoundError as error:
        raise ConfigError("no such log") from error


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def allowed(self):
        if self.client_address[0] == SUPERVISOR:
            return True
        self.answer(403, {"error": "Open this page from Home Assistant"})
        return False

    def answer(self, code, body, kind="application/json"):
        data = json.dumps(body).encode() if kind == "application/json" else body
        self.send_response(code)
        self.send_header("Content-Type", kind)
        self.send_header("Content-Length", str(len(data)))
        self.send_header("Cache-Control", "no-store")
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self):
        if not self.allowed():
            return
        if self.path.partition("?")[0] == "/":
            with open(PAGE, "rb") as file:
                self.answer(200, file.read(), "text/html; charset=utf-8")
        else:
            self.answer(404, {"error": "not found"})

    def do_POST(self):
        if not self.allowed():
            return
        # Everything is a POST: Home Assistant decodes a query, which breaks names with & or %.
        # Another website cannot send this type without the browser asking first
        if self.headers.get("Content-Type") != "application/json":
            self.answer(415, {"error": "JSON only"})
            return
        try:
            body = json.loads(self.rfile.read(int(self.headers.get("Content-Length") or 0)) or b"{}")
            answer, job = {}, body.get("job")
            if self.path == "/api/state":
                answer = get_state(job)
            elif self.path == "/api/log":
                answer = {"text": log_text(find_job(load_config(), job)["name"], body.get("name"))}
            elif self.path == "/api/browse":
                answer = browse(job, body.get("path"))
            elif self.path == "/api/config":
                update_jobs(job, body.get("before"), body["config"])
            elif self.path == "/api/run":
                with backup.lock:
                    jobs = load_config()
                    config = find_job(jobs, job)
                    folders = body.get("folders") or config["folders"]
                    # The page can be older than the settings, and another job can have the folder now
                    if any(name not in config["folders"] for name in folders):
                        raise ConfigError("this folder is not part of the job any more")
                    backup.start(jobs, config, folders, body.get("dry_run") is True)
            elif self.path == "/api/stop":
                with backup.lock:  # another job can have started since
                    if backup.state and (backup.state["job"], backup.state["log"]) == (job, body.get("log")):
                        backup.stop()
            else:
                self.answer(404, {"error": "not found"})
                return
            self.answer(200, answer)
        except (ValueError, AttributeError, KeyError) as error:  # ConfigError and bad JSON
            self.answer(400, {"error": str(error)})
        except OSError as error:
            self.answer(500, {"error": str(error)})


def main():
    signal.signal(signal.SIGTERM, lambda *_: (backup.stop(), os._exit(0)))
    if not os.path.exists(CONFIG):
        save_config(check_config({}))
    try:
        jobs, now = load_config(), datetime.now()
        for job in jobs:
            start = job["run_at_start"] and job["folders"]
            scheduler.plan[job["name"]] = {"schedule": job["schedule"], "next": now if start else next_run(job, now)}
        adopt_logs(jobs[0]["name"])
    except ConfigError as error:
        print(f"config.yaml: {error}", flush=True)
    except OSError as error:
        print(f"Cannot move the logs: {error}", flush=True)
    scheduler.start()
    print("Ready: open the page from Home Assistant", flush=True)
    ThreadingHTTPServer(("", PORT), Handler).serve_forever()


if __name__ == "__main__":
    main()
