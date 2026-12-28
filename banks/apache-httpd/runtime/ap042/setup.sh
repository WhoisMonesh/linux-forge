#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/ingest.conf
# Apache HTTP Server VirtualHost configuration (ingest.conf)
# Track: apache-httpd | Change-ID: ap042
<VirtualHost *:80>
    ServerName legacy-ap042.invalid
    DocumentRoot /var/www/ingest
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap042-error.log
CustomLog ${APACHE_LOG_DIR}/ap042-access.log combined
EOF
