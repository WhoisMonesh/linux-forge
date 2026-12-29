#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/cms-ssl.conf
# Apache HTTP Server VirtualHost configuration (cms-ssl.conf)
# Track: apache-httpd | Change-ID: ap136
<VirtualHost *:443>
    ServerName cms.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/cms.crt
    SSLCertificateKeyFile /etc/ssl/private/cms.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap136-error.log
CustomLog ${APACHE_LOG_DIR}/ap136-access.log combined
EOF
