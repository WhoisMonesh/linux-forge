#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/feed.conf
# Apache HTTP Server VirtualHost configuration (feed.conf)
# Track: apache-httpd | Change-ID: ap027
<VirtualHost *:80>
    ServerName legacy-ap027.invalid
    DocumentRoot /var/www/feed
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap027-error.log
CustomLog ${APACHE_LOG_DIR}/ap027-access.log combined
EOF
