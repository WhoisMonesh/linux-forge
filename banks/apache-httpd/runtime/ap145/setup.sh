#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/events-ssl.conf
# Apache HTTP Server VirtualHost configuration (events-ssl.conf)
# Track: apache-httpd | Change-ID: ap145
<VirtualHost *:443>
    ServerName events.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/events.crt
    SSLCertificateKeyFile /etc/ssl/private/events.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap145-error.log
CustomLog ${APACHE_LOG_DIR}/ap145-access.log combined
EOF
