#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/images.conf
# Apache HTTP Server VirtualHost configuration (images.conf)
# Track: apache-httpd | Change-ID: ap041
<VirtualHost *:80>
    ServerName legacy-ap041.invalid
    DocumentRoot /var/www/images
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap041-error.log
CustomLog ${APACHE_LOG_DIR}/ap041-access.log combined
EOF
