#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/chat.conf
# Apache HTTP Server VirtualHost configuration (chat.conf)
# Track: apache-httpd | Change-ID: ap014
<VirtualHost *:80>
    ServerName legacy-ap014.invalid
    DocumentRoot /var/www/chat
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap014-error.log
CustomLog ${APACHE_LOG_DIR}/ap014-access.log combined
EOF
