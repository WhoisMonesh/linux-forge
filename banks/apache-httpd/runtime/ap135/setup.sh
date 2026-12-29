#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/checkout-ssl.conf
# Apache HTTP Server VirtualHost configuration (checkout-ssl.conf)
# Track: apache-httpd | Change-ID: ap135
<VirtualHost *:443>
    ServerName checkout.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/checkout.crt
    SSLCertificateKeyFile /etc/ssl/private/checkout.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap135-error.log
CustomLog ${APACHE_LOG_DIR}/ap135-access.log combined
EOF
