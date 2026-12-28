#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/fraud.conf
# Apache HTTP Server VirtualHost configuration (fraud.conf)
# Track: apache-httpd | Change-ID: ap033
<VirtualHost *:80>
    ServerName legacy-ap033.invalid
    DocumentRoot /var/www/fraud
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap033-error.log
CustomLog ${APACHE_LOG_DIR}/ap033-access.log combined
EOF
