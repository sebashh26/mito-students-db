# Usa la imagen oficial de PostgreSQL
FROM postgres:17-alpine
LABEL maintainer="sebashh26@gmail.com"

# Configura variables de entorno
ENV POSTGRES_DB=mito-students
ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=root

# Copia el backup
COPY back_ms.backup /docker-entrypoint-initdb.d/back_ms.backup

# Genera el script dentro del contenedor
RUN echo '#!/bin/sh' > /docker-entrypoint-initdb.d/restore.sh \
 && echo 'echo "Esperando a que PostgreSQL esté listo..."' >> /docker-entrypoint-initdb.d/restore.sh \
 && echo 'until pg_isready -U "$POSTGRES_USER" -d "$POSTGRES_DB"; do sleep 1; done' >> /docker-entrypoint-initdb.d/restore.sh \
 && echo 'echo "Restaurando backup..."' >> /docker-entrypoint-initdb.d/restore.sh \
 && echo 'pg_restore --verbose --clean --if-exists --no-owner --exit-on-error -U "$POSTGRES_USER" -d "$POSTGRES_DB" /docker-entrypoint-initdb.d/back_ms.backup' >> /docker-entrypoint-initdb.d/restore.sh \
 && chmod +x /docker-entrypoint-initdb.d/restore.sh