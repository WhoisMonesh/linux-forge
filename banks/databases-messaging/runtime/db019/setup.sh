#!/usr/bin/env bash
mkdir -p /etc/postgresql/16/main/conf.d
cat <<'EOF' > /etc/postgresql/16/main/conf.d/dashboard.conf
# PostgreSQL 16 drop-in configuration (dashboard.conf | db019)
# Track: databases-messaging | Environment: production
# tuning for dashboard
max_connections = 10
shared_buffers = 1GB
work_mem = 16MB

# Connection & logging baseline
log_connections = on
log_disconnections = on
log_min_duration_statement = 250
idle_in_transaction_session_timeout = '60s'
statement_timeout = '30s'
EOF
