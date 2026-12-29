#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/accounts-ssl.conf
# Apache HTTP Server VirtualHost configuration (accounts-ssl.conf)
# Track: apache-httpd | Change-ID: ap121
<VirtualHost *:443>
    ServerName accounts.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/accounts.crt
    SSLCertificateKeyFile /etc/ssl/private/accounts.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap121-error.log
CustomLog ${APACHE_LOG_DIR}/ap121-access.log combined
EOF
