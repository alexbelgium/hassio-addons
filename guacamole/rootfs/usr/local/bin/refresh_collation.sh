#!/bin/sh
# Text indexes are sorted with the rules of the C library that built them. When the
# base image brings another glibc, rebuild them and record the new version.
# Called by the guacamole service once postgres is up and before Tomcat starts.

for db in $(psql -U postgres -Atc "SELECT datname FROM pg_database WHERE datallowconn AND datcollversion <> pg_database_collation_actual_version(oid)"); do
    echo "Rebuilding the indexes of database $db for the new system libraries"
    reindexdb -U postgres "$db" && psql -U postgres -c "ALTER DATABASE \"$db\" REFRESH COLLATION VERSION"
done
