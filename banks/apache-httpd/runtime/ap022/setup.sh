#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/downloads.conf
# Apache HTTP Server VirtualHost configuration (downloads.conf)
# Track: apache-httpd | Change-ID: ap022
<VirtualHost *:80>
    ServerName legacy-ap022.invalid
    DocumentRoot /var/www/downloads
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap022-error.log
CustomLog ${APACHE_LOG_DIR}/ap022-access.log combined
EOF
