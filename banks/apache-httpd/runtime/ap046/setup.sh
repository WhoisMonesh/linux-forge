#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/kiosk.conf
# Apache HTTP Server VirtualHost configuration (kiosk.conf)
# Track: apache-httpd | Change-ID: ap046
<VirtualHost *:80>
    ServerName legacy-ap046.invalid
    DocumentRoot /var/www/kiosk
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap046-error.log
CustomLog ${APACHE_LOG_DIR}/ap046-access.log combined
EOF
