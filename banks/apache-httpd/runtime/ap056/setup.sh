#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/mobile.conf
# Apache HTTP Server VirtualHost configuration (mobile.conf)
# Track: apache-httpd | Change-ID: ap056
<VirtualHost *:80>
    ServerName legacy-ap056.invalid
    DocumentRoot /var/www/mobile
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap056-error.log
CustomLog ${APACHE_LOG_DIR}/ap056-access.log combined
EOF
