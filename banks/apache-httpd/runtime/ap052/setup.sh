#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/maps.conf
# Apache HTTP Server VirtualHost configuration (maps.conf)
# Track: apache-httpd | Change-ID: ap052
<VirtualHost *:80>
    ServerName legacy-ap052.invalid
    DocumentRoot /var/www/maps
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap052-error.log
CustomLog ${APACHE_LOG_DIR}/ap052-access.log combined
EOF
