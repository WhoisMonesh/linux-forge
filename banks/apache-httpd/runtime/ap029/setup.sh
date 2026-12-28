#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/finance.conf
# Apache HTTP Server VirtualHost configuration (finance.conf)
# Track: apache-httpd | Change-ID: ap029
<VirtualHost *:80>
    ServerName legacy-ap029.invalid
    DocumentRoot /var/www/finance
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap029-error.log
CustomLog ${APACHE_LOG_DIR}/ap029-access.log combined
EOF
