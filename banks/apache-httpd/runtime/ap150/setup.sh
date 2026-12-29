#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/flags-ssl.conf
# Apache HTTP Server VirtualHost configuration (flags-ssl.conf)
# Track: apache-httpd | Change-ID: ap150
<VirtualHost *:443>
    ServerName flags.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/flags.crt
    SSLCertificateKeyFile /etc/ssl/private/flags.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap150-error.log
CustomLog ${APACHE_LOG_DIR}/ap150-access.log combined
EOF
