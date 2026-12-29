#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/docs-ssl.conf
# Apache HTTP Server VirtualHost configuration (docs-ssl.conf)
# Track: apache-httpd | Change-ID: ap141
<VirtualHost *:443>
    ServerName docs.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/docs.crt
    SSLCertificateKeyFile /etc/ssl/private/docs.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap141-error.log
CustomLog ${APACHE_LOG_DIR}/ap141-access.log combined
EOF
