#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/orders-ssl.conf
# Apache HTTP Server VirtualHost configuration (orders-ssl.conf)
# Track: apache-httpd | Change-ID: ap179
<VirtualHost *:443>
    ServerName orders.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/orders.crt
    SSLCertificateKeyFile /etc/ssl/private/orders.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap179-error.log
CustomLog ${APACHE_LOG_DIR}/ap179-access.log combined
EOF
