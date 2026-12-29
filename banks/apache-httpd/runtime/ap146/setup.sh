#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/export-ssl.conf
# Apache HTTP Server VirtualHost configuration (export-ssl.conf)
# Track: apache-httpd | Change-ID: ap146
<VirtualHost *:443>
    ServerName export.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/export.crt
    SSLCertificateKeyFile /etc/ssl/private/export.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap146-error.log
CustomLog ${APACHE_LOG_DIR}/ap146-access.log combined
EOF
