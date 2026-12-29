#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/billing-ssl.conf
# Apache HTTP Server VirtualHost configuration (billing-ssl.conf)
# Track: apache-httpd | Change-ID: ap128
<VirtualHost *:443>
    ServerName billing.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/billing.crt
    SSLCertificateKeyFile /etc/ssl/private/billing.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap128-error.log
CustomLog ${APACHE_LOG_DIR}/ap128-access.log combined
EOF
