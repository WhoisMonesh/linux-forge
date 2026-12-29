#!/usr/bin/env bash
mkdir -p /etc/nginx/conf.d /opt/tls /etc/cron.d
cat <<'EOF' > /etc/nginx/conf.d/tls-edge.conf
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
server {
    listen 443 ssl;
    server_name corp.internal;
    ssl_certificate /etc/ssl/expired/old.pem;
    ssl_certificate_key /opt/tls/privkey.pem;
}
EOF
cat <<'EOF' > /opt/tls/privkey.pem
# MANAGED KEY FIXTURE (non-secret lab placeholder)
KEY_ID=corp-edge-2026
EOF
chmod 644 /opt/tls/privkey.pem
cat <<'EOF' > /etc/cron.d/cert-renew
0 3 * * * root echo "renew disabled"
EOF
