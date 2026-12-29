#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/audit-ssl.conf
# Apache HTTP Server VirtualHost configuration (audit-ssl.conf)
# Track: apache-httpd | Change-ID: ap126
<VirtualHost *:443>
    ServerName audit.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/audit.crt
    SSLCertificateKeyFile /etc/ssl/private/audit.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap126-error.log
CustomLog ${APACHE_LOG_DIR}/ap126-access.log combined
EOF
