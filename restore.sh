#!/bin/bash
echo "🔄 Restaurando backup.dump en la base $POSTGRES_DB..."
pg_restore -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c /docker-entrypoint-initdb.d/backup.dump