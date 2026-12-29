#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/forum-ssl.conf
# Apache HTTP Server VirtualHost configuration (forum-ssl.conf)
# Track: apache-httpd | Change-ID: ap152
<VirtualHost *:443>
    ServerName forum.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/forum.crt
    SSLCertificateKeyFile /etc/ssl/private/forum.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap152-error.log
CustomLog ${APACHE_LOG_DIR}/ap152-access.log combined
EOF
