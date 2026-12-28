#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/gateway.conf
# Apache HTTP Server VirtualHost configuration (gateway.conf)
# Track: apache-httpd | Change-ID: ap034
<VirtualHost *:80>
    ServerName legacy-ap034.invalid
    DocumentRoot /var/www/gateway
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap034-error.log
CustomLog ${APACHE_LOG_DIR}/ap034-access.log combined
EOF
