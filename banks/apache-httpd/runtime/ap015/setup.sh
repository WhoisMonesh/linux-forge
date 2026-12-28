#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/checkout.conf
# Apache HTTP Server VirtualHost configuration (checkout.conf)
# Track: apache-httpd | Change-ID: ap015
<VirtualHost *:80>
    ServerName legacy-ap015.invalid
    DocumentRoot /var/www/checkout
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap015-error.log
CustomLog ${APACHE_LOG_DIR}/ap015-access.log combined
EOF
