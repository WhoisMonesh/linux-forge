#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/mail.conf
# Apache HTTP Server VirtualHost configuration (mail.conf)
# Track: apache-httpd | Change-ID: ap051
<VirtualHost *:80>
    ServerName legacy-ap051.invalid
    DocumentRoot /var/www/mail
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap051-error.log
CustomLog ${APACHE_LOG_DIR}/ap051-access.log combined
EOF
