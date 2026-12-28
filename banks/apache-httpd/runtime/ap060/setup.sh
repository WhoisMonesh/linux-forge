#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/partner.conf
# Apache HTTP Server VirtualHost configuration (partner.conf)
# Track: apache-httpd | Change-ID: ap060
<VirtualHost *:80>
    ServerName legacy-ap060.invalid
    DocumentRoot /var/www/partner
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap060-error.log
CustomLog ${APACHE_LOG_DIR}/ap060-access.log combined
EOF
