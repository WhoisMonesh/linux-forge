#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/files.conf
# Apache HTTP Server VirtualHost configuration (files.conf)
# Track: apache-httpd | Change-ID: ap028
<VirtualHost *:80>
    ServerName legacy-ap028.invalid
    DocumentRoot /var/www/files
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap028-error.log
CustomLog ${APACHE_LOG_DIR}/ap028-access.log combined
EOF
