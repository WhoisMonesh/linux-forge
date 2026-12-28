#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/email.conf
# Apache HTTP Server VirtualHost configuration (email.conf)
# Track: apache-httpd | Change-ID: ap023
<VirtualHost *:80>
    ServerName legacy-ap023.invalid
    DocumentRoot /var/www/email
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap023-error.log
CustomLog ${APACHE_LOG_DIR}/ap023-access.log combined
EOF
