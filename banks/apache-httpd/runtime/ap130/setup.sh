#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/booking-ssl.conf
# Apache HTTP Server VirtualHost configuration (booking-ssl.conf)
# Track: apache-httpd | Change-ID: ap130
<VirtualHost *:443>
    ServerName booking.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/booking.crt
    SSLCertificateKeyFile /etc/ssl/private/booking.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap130-error.log
CustomLog ${APACHE_LOG_DIR}/ap130-access.log combined
EOF
