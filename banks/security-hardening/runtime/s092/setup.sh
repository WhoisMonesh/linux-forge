#!/usr/bin/env bash
mkdir -p /etc/fail2ban/jail.d
cat <<'EOF' > /etc/fail2ban/jail.d/nginx-auth.local
# Nginx production server block (nginx-auth.local | s092)
server {
    listen 80;
    server_name fail2ban-jail-for-nginx-auth.corp.internal;
    access_log /var/log/nginx/s092-access.log;
    error_log  /var/log/nginx/s092-error.log warn;
    add_header X-Content-Type-Options "nosniff" always;
    location / {
        insecure_default_opt
    }
}
EOF
