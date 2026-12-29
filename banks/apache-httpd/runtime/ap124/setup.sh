#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/api-ssl.conf
# Apache HTTP Server VirtualHost configuration (api-ssl.conf)
# Track: apache-httpd | Change-ID: ap124
<VirtualHost *:443>
    ServerName api.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/api.crt
    SSLCertificateKeyFile /etc/ssl/private/api.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap124-error.log
CustomLog ${APACHE_LOG_DIR}/ap124-access.log combined
EOF
