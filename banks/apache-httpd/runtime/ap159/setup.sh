#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/hr-ssl.conf
# Apache HTTP Server VirtualHost configuration (hr-ssl.conf)
# Track: apache-httpd | Change-ID: ap159
<VirtualHost *:443>
    ServerName hr.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/hr.crt
    SSLCertificateKeyFile /etc/ssl/private/hr.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap159-error.log
CustomLog ${APACHE_LOG_DIR}/ap159-access.log combined
EOF
