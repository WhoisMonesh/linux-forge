#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/mobile-ssl.conf
# Apache HTTP Server VirtualHost configuration (mobile-ssl.conf)
# Track: apache-httpd | Change-ID: ap176
<VirtualHost *:443>
    ServerName mobile.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/mobile.crt
    SSLCertificateKeyFile /etc/ssl/private/mobile.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap176-error.log
CustomLog ${APACHE_LOG_DIR}/ap176-access.log combined
EOF
