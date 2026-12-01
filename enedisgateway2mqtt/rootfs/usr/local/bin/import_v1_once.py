"""Import V1 meter history once the V2 client has synchronized its meters."""

import asyncio
import os
import sqlite3
import sys
import time
from contextlib import closing
from pathlib import Path

import yaml  # Installed by the API image's uvicorn[standard] dependency.

DATABASE = Path("/data/myelectricaldata.db")
MARKER = Path("/data/.v1_imported")


def v1_source(config):
    if config.is_file():
        with config.open() as stream:
            storage_uri = (yaml.safe_load(stream) or {}).get("storage_uri")
        if storage_uri:
            return storage_uri
    cache = config.with_name("cache.db")
    return str(cache) if cache.is_file() else None


def pdls_ready():
    try:
        with closing(sqlite3.connect(f"{DATABASE.as_uri()}?mode=ro", uri=True)) as db:
            return db.execute("SELECT 1 FROM pdls LIMIT 1").fetchone() is not None
    except sqlite3.OperationalError:
        return False


async def import_history(source):
    from scripts.import_v1 import print_report
    from src.models.database import async_session_maker
    from src.services.import_v1 import TargetDatabaseError, V1SchemaError, run_import, to_source_url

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

        print("V1 import is waiting for the first V2 meter synchronization.")
        while not pdls_ready():
            time.sleep(60)

        if asyncio.run(import_history(source)):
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
