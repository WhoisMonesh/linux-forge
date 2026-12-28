#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/docs.conf
# Apache HTTP Server VirtualHost configuration (docs.conf)
# Track: apache-httpd | Change-ID: ap021
<VirtualHost *:80>
    ServerName legacy-ap021.invalid
    DocumentRoot /var/www/docs
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap021-error.log
CustomLog ${APACHE_LOG_DIR}/ap021-access.log combined
EOF
