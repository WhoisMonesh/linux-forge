#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/dashboard-ssl.conf
# Apache HTTP Server VirtualHost configuration (dashboard-ssl.conf)
# Track: apache-httpd | Change-ID: ap139
<VirtualHost *:443>
    ServerName dashboard.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/dashboard.crt
    SSLCertificateKeyFile /etc/ssl/private/dashboard.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap139-error.log
CustomLog ${APACHE_LOG_DIR}/ap139-access.log combined
EOF
