#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/cart.conf
# Apache HTTP Server VirtualHost configuration (cart.conf)
# Track: apache-httpd | Change-ID: ap011
<VirtualHost *:80>
    ServerName legacy-ap011.invalid
    DocumentRoot /var/www/cart
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap011-error.log
CustomLog ${APACHE_LOG_DIR}/ap011-access.log combined
EOF
