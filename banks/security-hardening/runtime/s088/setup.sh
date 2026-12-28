#!/usr/bin/env bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/nginx.rules
# Nginx production server block (nginx.rules | s088)
server {
    listen 80;
    server_name audit-rule-watch-etc-nginx.corp.internal;
    access_log /var/log/nginx/s088-access.log;
    error_log  /var/log/nginx/s088-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        LEGACY_AUDIT_RULE_s088
    }
}
EOF
