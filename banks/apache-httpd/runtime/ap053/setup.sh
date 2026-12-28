#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/media.conf
# Apache HTTP Server VirtualHost configuration (media.conf)
# Track: apache-httpd | Change-ID: ap053
<VirtualHost *:80>
    ServerName legacy-ap053.invalid
    DocumentRoot /var/www/media
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap053-error.log
CustomLog ${APACHE_LOG_DIR}/ap053-access.log combined
EOF
