#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/downloads-ssl.conf
# Apache HTTP Server VirtualHost configuration (downloads-ssl.conf)
# Track: apache-httpd | Change-ID: ap142
<VirtualHost *:443>
    ServerName downloads.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/downloads.crt
    SSLCertificateKeyFile /etc/ssl/private/downloads.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap142-error.log
CustomLog ${APACHE_LOG_DIR}/ap142-access.log combined
EOF
