#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/media-ssl.conf
# Apache HTTP Server VirtualHost configuration (media-ssl.conf)
# Track: apache-httpd | Change-ID: ap173
<VirtualHost *:443>
    ServerName media.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/media.crt
    SSLCertificateKeyFile /etc/ssl/private/media.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap173-error.log
CustomLog ${APACHE_LOG_DIR}/ap173-access.log combined
EOF
