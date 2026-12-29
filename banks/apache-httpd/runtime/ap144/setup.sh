#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/erp-ssl.conf
# Apache HTTP Server VirtualHost configuration (erp-ssl.conf)
# Track: apache-httpd | Change-ID: ap144
<VirtualHost *:443>
    ServerName erp.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/erp.crt
    SSLCertificateKeyFile /etc/ssl/private/erp.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap144-error.log
CustomLog ${APACHE_LOG_DIR}/ap144-access.log combined
EOF
