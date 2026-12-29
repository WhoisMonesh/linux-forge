#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/invoice-ssl.conf
# Apache HTTP Server VirtualHost configuration (invoice-ssl.conf)
# Track: apache-httpd | Change-ID: ap164
<VirtualHost *:443>
    ServerName invoice.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/invoice.crt
    SSLCertificateKeyFile /etc/ssl/private/invoice.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap164-error.log
CustomLog ${APACHE_LOG_DIR}/ap164-access.log combined
EOF
