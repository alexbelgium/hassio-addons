"""Import V1 meter history once the V2 client has synchronized its meters."""

import asyncio
import os
import shutil
import sqlite3
import sys
import tempfile
from contextlib import closing
from datetime import datetime, timedelta, timezone
from pathlib import Path

import yaml  # Installed by the API image's uvicorn[standard] dependency.

MARKER = Path("/data/.v1_imported")


def v1_source(config):
    if config.is_file():
        with config.open() as stream:
            storage_uri = (yaml.safe_load(stream) or {}).get("storage_uri")
        # V1 ignored SQLite URLs and always used cache.db
        if storage_uri and not storage_uri.startswith("sqlite"):
            return storage_uri
    cache = config.with_name("cache.db")
    return str(cache) if cache.is_file() else None


def recovered_copy(cache, folder):
    """Copy cache.db with its sidecars and let SQLite roll back an interrupted write.

    An add-on update can kill V1 mid-write, and the upstream importer opens its
    source read-only, which SQLite refuses while a rollback journal is pending.
    """
    for suffix in ("", "-journal", "-wal", "-shm"):
        sidecar = Path(f"{cache}{suffix}")
        if sidecar.is_file():
            shutil.copy(sidecar, folder)
    copy = Path(folder) / Path(cache).name
    with closing(sqlite3.connect(copy)) as db:
        db.execute("SELECT count(*) FROM sqlite_master").fetchone()
    return str(copy)


async def import_history(source):
    from sqlalchemy import select
    from sqlalchemy.exc import DBAPIError

    from scripts.import_v1 import print_report
    from src.models.client_mode import SyncStatus, SyncStatusType
    from src.models.database import async_session_maker
    from src.services.import_v1 import TargetDatabaseError, V1SchemaError, run_import, to_source_url

    # Importing during a sync can leave V1 and V2 load curve points of different
    # steps on the same day, so wait for five quiet minutes after the first sync.
    quiet = 0
    while quiet < 5:
        await asyncio.sleep(60)
        try:
            async with async_session_maker() as db:
                rows = (await db.execute(select(SyncStatus.status, SyncStatus.last_sync_at))).all()
            # A row left running by a killed sync must not block the import forever
            recent = datetime.now(timezone.utc) - timedelta(hours=6)
            running = any(s == SyncStatusType.RUNNING and last and last > recent for s, last in rows)
            quiet = quiet + 1 if rows and not running else 0
        except DBAPIError:
            quiet = 0  # The client has not created its schema yet.

    try:
        async with async_session_maker() as db:
            report = await run_import(to_source_url(source), db)
    except (V1SchemaError, TargetDatabaseError) as error:
        # These name missing tables or the database version, never the source URL.
        print(f"V1 import refused: {error}")
        return False
    print_report(report)
    return not report.unknown_pdls


def main():
    if MARKER.exists():
        return
    try:
        source = v1_source(Path(sys.argv[1]))
        if not source:
            print("V1 import skipped. No V1 database found.")
            return

        print("V1 import is waiting for the first V2 synchronization to finish.")
        with tempfile.TemporaryDirectory() as folder:
            if "://" not in source:
                source = recovered_copy(source, folder)
            complete = asyncio.run(import_history(source))
        if complete:
            MARKER.touch()
            return
    except Exception as error:
        # Exception messages can contain the source URL and its credentials.
        print(f"V1 import failed ({type(error).__name__}).")
    print("V1 import will retry at the next add-on start.")


if __name__ == "__main__":
    os.chdir("/app")
    sys.path.insert(0, "/app")
    main()
