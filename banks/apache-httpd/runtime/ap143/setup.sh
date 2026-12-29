#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/email-ssl.conf
# Apache HTTP Server VirtualHost configuration (email-ssl.conf)
# Track: apache-httpd | Change-ID: ap143
<VirtualHost *:443>
    ServerName email.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/email.crt
    SSLCertificateKeyFile /etc/ssl/private/email.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap143-error.log
CustomLog ${APACHE_LOG_DIR}/ap143-access.log combined
EOF
