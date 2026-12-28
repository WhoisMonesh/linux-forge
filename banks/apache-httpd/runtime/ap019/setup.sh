#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/dashboard.conf
# Apache HTTP Server VirtualHost configuration (dashboard.conf)
# Track: apache-httpd | Change-ID: ap019
<VirtualHost *:80>
    ServerName legacy-ap019.invalid
    DocumentRoot /var/www/dashboard
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap019-error.log
CustomLog ${APACHE_LOG_DIR}/ap019-access.log combined
EOF
