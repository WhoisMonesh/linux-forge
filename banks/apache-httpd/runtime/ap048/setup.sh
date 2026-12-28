#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/legal.conf
# Apache HTTP Server VirtualHost configuration (legal.conf)
# Track: apache-httpd | Change-ID: ap048
<VirtualHost *:80>
    ServerName legacy-ap048.invalid
    DocumentRoot /var/www/legal
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap048-error.log
CustomLog ${APACHE_LOG_DIR}/ap048-access.log combined
EOF
