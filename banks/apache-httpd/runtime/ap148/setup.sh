#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/files-ssl.conf
# Apache HTTP Server VirtualHost configuration (files-ssl.conf)
# Track: apache-httpd | Change-ID: ap148
<VirtualHost *:443>
    ServerName files.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/files.crt
    SSLCertificateKeyFile /etc/ssl/private/files.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap148-error.log
CustomLog ${APACHE_LOG_DIR}/ap148-access.log combined
EOF
