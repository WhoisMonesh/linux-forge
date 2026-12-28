#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/identity.conf
# Apache HTTP Server VirtualHost configuration (identity.conf)
# Track: apache-httpd | Change-ID: ap040
<VirtualHost *:80>
    ServerName legacy-ap040.invalid
    DocumentRoot /var/www/identity
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap040-error.log
CustomLog ${APACHE_LOG_DIR}/ap040-access.log combined
EOF
