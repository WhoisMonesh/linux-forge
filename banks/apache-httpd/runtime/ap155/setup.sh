#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/geo-ssl.conf
# Apache HTTP Server VirtualHost configuration (geo-ssl.conf)
# Track: apache-httpd | Change-ID: ap155
<VirtualHost *:443>
    ServerName geo.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/geo.crt
    SSLCertificateKeyFile /etc/ssl/private/geo.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap155-error.log
CustomLog ${APACHE_LOG_DIR}/ap155-access.log combined
EOF
