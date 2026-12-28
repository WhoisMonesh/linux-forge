#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/loyalty.conf
# Apache HTTP Server VirtualHost configuration (loyalty.conf)
# Track: apache-httpd | Change-ID: ap050
<VirtualHost *:80>
    ServerName legacy-ap050.invalid
    DocumentRoot /var/www/loyalty
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap050-error.log
CustomLog ${APACHE_LOG_DIR}/ap050-access.log combined
EOF
