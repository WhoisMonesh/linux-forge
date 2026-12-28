#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/geo.conf
# Apache HTTP Server VirtualHost configuration (geo.conf)
# Track: apache-httpd | Change-ID: ap035
<VirtualHost *:80>
    ServerName legacy-ap035.invalid
    DocumentRoot /var/www/geo
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap035-error.log
CustomLog ${APACHE_LOG_DIR}/ap035-access.log combined
EOF
