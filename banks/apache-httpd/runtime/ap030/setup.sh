#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/flags.conf
# Apache HTTP Server VirtualHost configuration (flags.conf)
# Track: apache-httpd | Change-ID: ap030
<VirtualHost *:80>
    ServerName legacy-ap030.invalid
    DocumentRoot /var/www/flags
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap030-error.log
CustomLog ${APACHE_LOG_DIR}/ap030-access.log combined
EOF
