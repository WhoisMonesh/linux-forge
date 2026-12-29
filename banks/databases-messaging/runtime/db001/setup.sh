#!/usr/bin/env bash
mkdir -p /etc/postgresql/16/main/conf.d
cat <<'EOF' > /etc/postgresql/16/main/conf.d/accounts.conf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# PostgreSQL 16 drop-in configuration (accounts.conf | db001)
# Track: databases-messaging | Environment: production
# tuning for accounts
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
