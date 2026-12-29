#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/legal-ssl.conf
# Apache HTTP Server VirtualHost configuration (legal-ssl.conf)
# Track: apache-httpd | Change-ID: ap168
<VirtualHost *:443>
    ServerName legal.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/legal.crt
    SSLCertificateKeyFile /etc/ssl/private/legal.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap168-error.log
CustomLog ${APACHE_LOG_DIR}/ap168-access.log combined
EOF
