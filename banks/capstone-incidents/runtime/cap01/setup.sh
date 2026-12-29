#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available /etc/apache2/sites-available /var/www/app
cat <<'EOF' > /etc/nginx/sites-available/edge.conf
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
upstream app_backend {
    server 127.0.0.1:19999;
}
server {
    listen 80;
    server_name edge.corp.internal;
    location / {
        proxy_pass http://app_backend;
    }
}
EOF
cat <<'EOF' > /etc/apache2/sites-available/backend.conf
<VirtualHost *:8080>
    ServerName old.invalid.local
    DocumentRoot /var/www/app
    ErrorLog /var/log/apache2/app-error.log
</VirtualHost>
EOF
cat <<'EOF' > /var/www/app/health.sh
#!/usr/bin/env bash
echo "ok"
EOF
chmod 644 /var/www/app/health.sh
