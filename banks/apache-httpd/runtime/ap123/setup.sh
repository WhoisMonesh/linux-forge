#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/analytics-ssl.conf
# Apache HTTP Server VirtualHost configuration (analytics-ssl.conf)
# Track: apache-httpd | Change-ID: ap123
<VirtualHost *:443>
    ServerName analytics.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/analytics.crt
    SSLCertificateKeyFile /etc/ssl/private/analytics.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap123-error.log
CustomLog ${APACHE_LOG_DIR}/ap123-access.log combined
EOF
