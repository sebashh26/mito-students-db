#!/bin/sh
pg_restore -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c /docker-entrypoint-initdb.d/back_ms.backup