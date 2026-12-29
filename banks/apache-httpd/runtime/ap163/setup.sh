#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/inventory-ssl.conf
# Apache HTTP Server VirtualHost configuration (inventory-ssl.conf)
# Track: apache-httpd | Change-ID: ap163
<VirtualHost *:443>
    ServerName inventory.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/inventory.crt
    SSLCertificateKeyFile /etc/ssl/private/inventory.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap163-error.log
CustomLog ${APACHE_LOG_DIR}/ap163-access.log combined
EOF
