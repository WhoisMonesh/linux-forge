#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/gateway-ssl.conf
# Apache HTTP Server VirtualHost configuration (gateway-ssl.conf)
# Track: apache-httpd | Change-ID: ap154
<VirtualHost *:443>
    ServerName gateway.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/gateway.crt
    SSLCertificateKeyFile /etc/ssl/private/gateway.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap154-error.log
CustomLog ${APACHE_LOG_DIR}/ap154-access.log combined
EOF
