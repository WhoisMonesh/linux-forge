#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/cms.conf
# Apache HTTP Server VirtualHost configuration (cms.conf)
# Track: apache-httpd | Change-ID: ap016
<VirtualHost *:80>
    ServerName legacy-ap016.invalid
    DocumentRoot /var/www/cms
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap016-error.log
CustomLog ${APACHE_LOG_DIR}/ap016-access.log combined
EOF
