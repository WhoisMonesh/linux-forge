#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/catalog.conf
# Apache HTTP Server VirtualHost configuration (catalog.conf)
# Track: apache-httpd | Change-ID: ap012
<VirtualHost *:80>
    ServerName legacy-ap012.invalid
    DocumentRoot /var/www/catalog
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap012-error.log
CustomLog ${APACHE_LOG_DIR}/ap012-access.log combined
EOF
