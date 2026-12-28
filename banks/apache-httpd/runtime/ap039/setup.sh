#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/hr.conf
# Apache HTTP Server VirtualHost configuration (hr.conf)
# Track: apache-httpd | Change-ID: ap039
<VirtualHost *:80>
    ServerName legacy-ap039.invalid
    DocumentRoot /var/www/hr
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap039-error.log
CustomLog ${APACHE_LOG_DIR}/ap039-access.log combined
EOF
