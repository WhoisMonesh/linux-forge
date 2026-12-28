#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/cdn.conf
# Apache HTTP Server VirtualHost configuration (cdn.conf)
# Track: apache-httpd | Change-ID: ap013
<VirtualHost *:80>
    ServerName legacy-ap013.invalid
    DocumentRoot /var/www/cdn
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap013-error.log
CustomLog ${APACHE_LOG_DIR}/ap013-access.log combined
EOF
