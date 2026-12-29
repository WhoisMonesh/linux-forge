#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/metrics-ssl.conf
# Apache HTTP Server VirtualHost configuration (metrics-ssl.conf)
# Track: apache-httpd | Change-ID: ap175
<VirtualHost *:443>
    ServerName metrics.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/metrics.crt
    SSLCertificateKeyFile /etc/ssl/private/metrics.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap175-error.log
CustomLog ${APACHE_LOG_DIR}/ap175-access.log combined
EOF
