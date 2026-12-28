#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/orders.conf
# Apache HTTP Server VirtualHost configuration (orders.conf)
# Track: apache-httpd | Change-ID: ap059
<VirtualHost *:80>
    ServerName legacy-ap059.invalid
    DocumentRoot /var/www/orders
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap059-error.log
CustomLog ${APACHE_LOG_DIR}/ap059-access.log combined
EOF
