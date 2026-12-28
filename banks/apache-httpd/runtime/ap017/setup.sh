#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/config.conf
# Apache HTTP Server VirtualHost configuration (config.conf)
# Track: apache-httpd | Change-ID: ap017
<VirtualHost *:80>
    ServerName legacy-ap017.invalid
    DocumentRoot /var/www/config
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap017-error.log
CustomLog ${APACHE_LOG_DIR}/ap017-access.log combined
EOF
