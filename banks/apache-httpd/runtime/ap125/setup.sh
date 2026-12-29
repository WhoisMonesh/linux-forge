#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/assets-ssl.conf
# Apache HTTP Server VirtualHost configuration (assets-ssl.conf)
# Track: apache-httpd | Change-ID: ap125
<VirtualHost *:443>
    ServerName assets.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/assets.crt
    SSLCertificateKeyFile /etc/ssl/private/assets.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap125-error.log
CustomLog ${APACHE_LOG_DIR}/ap125-access.log combined
EOF
