#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/notify-ssl.conf
# Apache HTTP Server VirtualHost configuration (notify-ssl.conf)
# Track: apache-httpd | Change-ID: ap177
<VirtualHost *:443>
    ServerName notify.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/notify.crt
    SSLCertificateKeyFile /etc/ssl/private/notify.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap177-error.log
CustomLog ${APACHE_LOG_DIR}/ap177-access.log combined
EOF
