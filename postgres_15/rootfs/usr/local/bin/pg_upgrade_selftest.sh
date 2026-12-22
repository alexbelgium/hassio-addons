#!/usr/bin/env bash
# shellcheck shell=bash
#
# Run by the image build: for every older PostgreSQL major the image ships, create a cluster
# with a VectorChord index, upgrade it with the script the add-on runs at startup, and read the
# data back. A base image whose pieces no longer fit together fails the build instead of the
# database of whoever updates first.
set -euo pipefail

export PGDATA=/tmp/selftest/database BUILD_VERSION=selftest
read -r -a AS_PG <<< "${PG_UPGRADE_RUNAS-gosu postgres}"
# Answered through the VectorChord index
SQL="SELECT id FROM selftest ORDER BY e <-> '[1,2,3]' LIMIT 1"

# Exercise the exact startup readiness probe with a delayed server and a permanently
# unavailable server. A signal probe can be denied on HA OS even when the server is alive.
# Stub pg_isready to force the timing rather than relying on a slow database startup.
probe_dir="$(mktemp -d)"
(
    trap 'rm -rf "$probe_dir"' EXIT
    cat > "$probe_dir/pg_isready" <<'PROBE'
#!/usr/bin/env bash
count="$(cat "$PROBE_COUNT" 2>/dev/null || echo 0)"
count=$((count + 1))
echo "$count" > "$PROBE_COUNT"
[ "$count" -ge "$PROBE_READY_AFTER" ]
PROBE
    chmod +x "$probe_dir/pg_isready"
    export PROBE_COUNT="$probe_dir/count" PROBE_READY_AFTER=3
    export PATH="$probe_dir:$PATH"
    # This simulates a restricted container that denies a signal to the postgres UID.
    kill() { return 1; }
    export -f kill
    /usr/local/bin/pg_wait_ready.sh localhost 5432 postgres 5 0
    [ "$(cat "$PROBE_COUNT")" = 3 ]
    rm "$PROBE_COUNT"
    export PROBE_READY_AFTER=99
    if /usr/local/bin/pg_wait_ready.sh localhost 5432 postgres 3 0; then
        echo "Self-test FAILED: an unavailable postgres was declared ready"
        exit 1
    fi
    [ "$(cat "$PROBE_COUNT")" = 3 ]
)

# Exercise the exact startup directory resolver, even in the pinned PostgreSQL 15 image.
resolve=/usr/local/bin/pg_resolve_data.sh
rm -rf /tmp/selftest
mkdir -p "$PGDATA"
[ "$("$resolve" "$PGDATA")" = "$PGDATA" ]
echo 17 > "$PGDATA/PG_VERSION"
[ "$("$resolve" "$PGDATA")" = "$PGDATA" ]
mkdir "$PGDATA/17"
mv "$PGDATA/PG_VERSION" "$PGDATA/17/PG_VERSION"
[ "$("$resolve" "$PGDATA")" = "$PGDATA/17" ]
echo 18 > "$PGDATA/PG_VERSION"
if "$resolve" "$PGDATA"; then
    echo "Self-test FAILED: ambiguous clusters were accepted"
    exit 1
fi
rm "$PGDATA/PG_VERSION"
mv "$PGDATA/17" "$PGDATA/17.pg17.bak"
mkdir "$PGDATA/17.upgrade"
echo 17 > "$PGDATA/17.upgrade/READY"
[ "$("$resolve" "$PGDATA")" = "$PGDATA/17" ]
rm "$PGDATA/17.upgrade/READY"
if "$resolve" "$PGDATA"; then
    echo "Self-test FAILED: non-empty unrecognized data directory was accepted"
    exit 1
fi

for bindir in /usr/lib/postgresql/*/bin; do
    old="$(basename "$(dirname "$bindir")")"
    [ "$old" != "$PG_MAJOR" ] || continue
    echo "Self-test: upgrade of a PostgreSQL $old cluster to $PG_MAJOR"

    rm -rf /tmp/selftest
    export PGDATA=/tmp/selftest/database
    # PostgreSQL 17 was shipped with the versioned directory layout (#3405).
    if [ "$old" = 17 ]; then
        PGDATA="$PGDATA/$old"
        mkdir -p "$(dirname "$PGDATA")"
        [ "$(id -u)" != 0 ] || chown postgres "$(dirname "$PGDATA")"
    fi
    mkdir -p /tmp/selftest
    [ "$(id -u)" != 0 ] || chown postgres /tmp/selftest
    "${AS_PG[@]}" "$bindir/initdb" -U postgres -D "$PGDATA" > /dev/null

    # Started as the add-on starts a cluster it could not upgrade: the old server with the
    # settings of this image, so those are checked against every major too
    sed "s@##PGDATA@$PGDATA@" /var/postgresql-conf-tpl/postgresql.ssd.conf > /tmp/selftest/postgresql.conf
    "${AS_PG[@]}" "$bindir/pg_ctl" -w -D "$PGDATA" -l /tmp/selftest/old.log start > /dev/null \
        -o "-c config_file=/tmp/selftest/postgresql.conf -c listen_addresses='' -c unix_socket_directories=/tmp/selftest" \
        || { cat /tmp/selftest/old.log; exit 1; }
    "${AS_PG[@]}" "$bindir/psql" -h /tmp/selftest -U postgres -v ON_ERROR_STOP=1 -q \
        -c "SET client_min_messages = warning" \
        -c "CREATE EXTENSION vchord CASCADE" \
        -c "CREATE TABLE selftest (id int, e vector(3))" \
        -c "INSERT INTO selftest SELECT g, ARRAY[g, 2, 3]::real[]::vector FROM generate_series(1, 100) g" \
        -c "CREATE INDEX ON selftest USING vchordrq (e vector_l2_ops)"
    "${AS_PG[@]}" "$bindir/pg_ctl" -w -D "$PGDATA" stop > /dev/null

    PGDATA="$("$resolve" /tmp/selftest/database)"
    if [ "$old" = 17 ]; then
        # A conflicting retained backup prevents upgrade, but the live nested cluster must
        # still be selected and the original server major reported for fallback.
        mkdir "$PGDATA.pg$old.bak"
        rc=0
        /usr/local/bin/pg_major_upgrade.sh || rc=$?
        [ "$rc" = 1 ] && [ "$(cat "$PGDATA/PG_VERSION")" = "$old" ] || exit 1
        [ "$("$resolve" /tmp/selftest/database)" = "$PGDATA" ]
        "${AS_PG[@]}" "$bindir/pg_ctl" -w -D "$PGDATA" -l /tmp/selftest/fallback.log start > /dev/null \
            -o "-c config_file=/tmp/selftest/postgresql.conf -c listen_addresses='' -c unix_socket_directories=/tmp/selftest" \
            || { cat /tmp/selftest/fallback.log; exit 1; }
        [ "$("${AS_PG[@]}" "$bindir/psql" -h /tmp/selftest -U postgres -AtqX -c "$SQL")" = 1 ]
        "${AS_PG[@]}" "$bindir/pg_ctl" -w -D "$PGDATA" stop > /dev/null
        rmdir "$PGDATA.pg$old.bak"
    fi
    rc=0
    /usr/local/bin/pg_major_upgrade.sh || rc=$?
    if [ "$rc" != 10 ] || [ "$(cat "$PGDATA/PG_VERSION")" != "$PG_MAJOR" ]; then
        echo "Self-test FAILED: upgrade from PostgreSQL $old to $PG_MAJOR returned $rc"
        exit 1
    fi

    [ "$("$resolve" /tmp/selftest/database)" = "$PGDATA" ]
    "${AS_PG[@]}" pg_ctl -W -D "$PGDATA" -l /tmp/selftest/new.log start > /dev/null \
        -o "-c config_file=/tmp/selftest/postgresql.conf -c listen_addresses='' -c unix_socket_directories=/tmp/selftest" \
        || { cat /tmp/selftest/new.log; exit 1; }
    /usr/local/bin/pg_wait_ready.sh /tmp/selftest 5432 postgres || { cat /tmp/selftest/new.log; exit 1; }
    "${AS_PG[@]}" psql -h /tmp/selftest -U postgres -AtqX -c "SET enable_seqscan = off" -c "EXPLAIN $SQL" | grep -q "Index Scan using selftest_e_idx"
    [ "$("${AS_PG[@]}" psql -h /tmp/selftest -U postgres -AtqX -c "SET enable_seqscan = off" -c "$SQL")" = 1 ]
    "${AS_PG[@]}" pg_ctl -w -D "$PGDATA" stop > /dev/null
done
rm -rf /tmp/selftest
