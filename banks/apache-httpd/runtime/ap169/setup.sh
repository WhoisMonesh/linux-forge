#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/links-ssl.conf
# Apache HTTP Server VirtualHost configuration (links-ssl.conf)
# Track: apache-httpd | Change-ID: ap169
<VirtualHost *:443>
    ServerName links.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/links.crt
    SSLCertificateKeyFile /etc/ssl/private/links.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap169-error.log
CustomLog ${APACHE_LOG_DIR}/ap169-access.log combined
EOF
