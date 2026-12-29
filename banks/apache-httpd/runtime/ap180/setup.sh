#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/partner-ssl.conf
# Apache HTTP Server VirtualHost configuration (partner-ssl.conf)
# Track: apache-httpd | Change-ID: ap180
<VirtualHost *:443>
    ServerName partner.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/partner.crt
    SSLCertificateKeyFile /etc/ssl/private/partner.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap180-error.log
CustomLog ${APACHE_LOG_DIR}/ap180-access.log combined
EOF
