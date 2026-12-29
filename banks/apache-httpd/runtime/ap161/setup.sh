#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/images-ssl.conf
# Apache HTTP Server VirtualHost configuration (images-ssl.conf)
# Track: apache-httpd | Change-ID: ap161
<VirtualHost *:443>
    ServerName images.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/images.crt
    SSLCertificateKeyFile /etc/ssl/private/images.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap161-error.log
CustomLog ${APACHE_LOG_DIR}/ap161-access.log combined
EOF
