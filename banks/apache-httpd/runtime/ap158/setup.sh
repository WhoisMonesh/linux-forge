#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/helpdesk-ssl.conf
# Apache HTTP Server VirtualHost configuration (helpdesk-ssl.conf)
# Track: apache-httpd | Change-ID: ap158
<VirtualHost *:443>
    ServerName helpdesk.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/helpdesk.crt
    SSLCertificateKeyFile /etc/ssl/private/helpdesk.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap158-error.log
CustomLog ${APACHE_LOG_DIR}/ap158-access.log combined
EOF
