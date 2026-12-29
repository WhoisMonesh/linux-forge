#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/crm-ssl.conf
# Apache HTTP Server VirtualHost configuration (crm-ssl.conf)
# Track: apache-httpd | Change-ID: ap138
<VirtualHost *:443>
    ServerName crm.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/crm.crt
    SSLCertificateKeyFile /etc/ssl/private/crm.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap138-error.log
CustomLog ${APACHE_LOG_DIR}/ap138-access.log combined
EOF
