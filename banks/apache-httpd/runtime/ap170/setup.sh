#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/loyalty-ssl.conf
# Apache HTTP Server VirtualHost configuration (loyalty-ssl.conf)
# Track: apache-httpd | Change-ID: ap170
<VirtualHost *:443>
    ServerName loyalty.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/loyalty.crt
    SSLCertificateKeyFile /etc/ssl/private/loyalty.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap170-error.log
CustomLog ${APACHE_LOG_DIR}/ap170-access.log combined
EOF
