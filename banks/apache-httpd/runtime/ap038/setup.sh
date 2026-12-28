#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/helpdesk.conf
# Apache HTTP Server VirtualHost configuration (helpdesk.conf)
# Track: apache-httpd | Change-ID: ap038
<VirtualHost *:80>
    ServerName legacy-ap038.invalid
    DocumentRoot /var/www/helpdesk
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap038-error.log
CustomLog ${APACHE_LOG_DIR}/ap038-access.log combined
EOF
