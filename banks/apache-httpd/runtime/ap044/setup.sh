#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/invoice.conf
# Apache HTTP Server VirtualHost configuration (invoice.conf)
# Track: apache-httpd | Change-ID: ap044
<VirtualHost *:80>
    ServerName legacy-ap044.invalid
    DocumentRoot /var/www/invoice
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap044-error.log
CustomLog ${APACHE_LOG_DIR}/ap044-access.log combined
EOF
