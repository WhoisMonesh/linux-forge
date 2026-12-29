#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/mail-ssl.conf
# Apache HTTP Server VirtualHost configuration (mail-ssl.conf)
# Track: apache-httpd | Change-ID: ap171
<VirtualHost *:443>
    ServerName mail.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/mail.crt
    SSLCertificateKeyFile /etc/ssl/private/mail.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap171-error.log
CustomLog ${APACHE_LOG_DIR}/ap171-access.log combined
EOF
