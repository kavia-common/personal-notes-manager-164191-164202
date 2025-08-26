#!/bin/bash
# Initialize MySQL schema for notes application.
# This script is idempotent and safe to run multiple times.

set -euo pipefail

DB_NAME="${DB_NAME:-myapp}"
DB_USER="${DB_USER:-appuser}"
DB_PASSWORD="${DB_PASSWORD:-dbuser123}"
DB_PORT="${DB_PORT:-5000}"

SCHEMA_FILE="${SCHEMA_FILE:-schema.sql}"

echo "[init_db] Starting schema initialization..."
echo "[init_db] Using:"
echo "  DB_NAME=${DB_NAME}"
echo "  DB_USER=${DB_USER}"
echo "  DB_PORT=${DB_PORT}"
echo "  SCHEMA_FILE=${SCHEMA_FILE}"

if [ ! -f "${SCHEMA_FILE}" ]; then
  echo "[init_db] ERROR: Schema file '${SCHEMA_FILE}' not found."
  exit 1
fi

# Prefer local socket if available and server is running there; otherwise use TCP on configured port
SOCKET="/var/run/mysqld/mysqld.sock"
USE_SOCKET=0
if [ -S "${SOCKET}" ] && sudo mysqladmin ping --socket="${SOCKET}" --silent 2>/dev/null; then
  USE_SOCKET=1
fi

echo "[init_db] Applying schema..."
if [ "${USE_SOCKET}" -eq 1 ]; then
  # Use root via socket; root password may be set by startup.sh
  sudo mysql --socket="${SOCKET}" < "${SCHEMA_FILE}"
else
  # Use TCP with app user credentials created by startup.sh
  mysql -u "${DB_USER}" -p"${DB_PASSWORD}" -h 127.0.0.1 -P "${DB_PORT}" < "${SCHEMA_FILE}"
fi

echo "[init_db] Schema applied successfully."

# Create convenience file with connection and table info
cat > init_status.txt <<EOF
Initialization complete.

Database: ${DB_NAME}
Table(s): notes

Connect using:
$(cat db_connection.txt 2>/dev/null || echo "mysql -u ${DB_USER} -p${DB_PASSWORD} -h localhost -P ${DB_PORT} ${DB_NAME}")

Ran file: ${SCHEMA_FILE}
Timestamp: $(date -u +"%Y-%m-%dT%H:%M:%SZ")
EOF

echo "[init_db] Wrote init_status.txt"
