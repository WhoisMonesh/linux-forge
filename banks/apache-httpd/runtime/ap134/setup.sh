#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/chat-ssl.conf
# Apache HTTP Server VirtualHost configuration (chat-ssl.conf)
# Track: apache-httpd | Change-ID: ap134
<VirtualHost *:443>
    ServerName chat.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/chat.crt
    SSLCertificateKeyFile /etc/ssl/private/chat.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap134-error.log
CustomLog ${APACHE_LOG_DIR}/ap134-access.log combined
EOF
