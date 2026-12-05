#!/bin/sh
# Render entrega host/puerto/base por separado: se arma la URL JDBC
if [ -z "$DB_URL" ] && [ -n "$DB_HOST" ]; then
  export DB_URL="jdbc:postgresql://${DB_HOST}:${DB_PORT:-5432}/${DB_NAME}"
fi
export APP_URL="${APP_URL:-$RENDER_EXTERNAL_URL}"
exec java -jar /app/app.jar
