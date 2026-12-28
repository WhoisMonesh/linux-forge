#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/events.conf
# Apache HTTP Server VirtualHost configuration (events.conf)
# Track: apache-httpd | Change-ID: ap025
<VirtualHost *:80>
    ServerName legacy-ap025.invalid
    DocumentRoot /var/www/events
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap025-error.log
CustomLog ${APACHE_LOG_DIR}/ap025-access.log combined
EOF
