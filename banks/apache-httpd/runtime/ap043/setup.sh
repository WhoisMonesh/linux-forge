#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/inventory.conf
# Apache HTTP Server VirtualHost configuration (inventory.conf)
# Track: apache-httpd | Change-ID: ap043
<VirtualHost *:80>
    ServerName legacy-ap043.invalid
    DocumentRoot /var/www/inventory
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap043-error.log
CustomLog ${APACHE_LOG_DIR}/ap043-access.log combined
EOF
