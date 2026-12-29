#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/cdn-ssl.conf
# Apache HTTP Server VirtualHost configuration (cdn-ssl.conf)
# Track: apache-httpd | Change-ID: ap133
<VirtualHost *:443>
    ServerName cdn.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/cdn.crt
    SSLCertificateKeyFile /etc/ssl/private/cdn.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap133-error.log
CustomLog ${APACHE_LOG_DIR}/ap133-access.log combined
EOF
