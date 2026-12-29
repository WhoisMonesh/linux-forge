#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/forms-ssl.conf
# Apache HTTP Server VirtualHost configuration (forms-ssl.conf)
# Track: apache-httpd | Change-ID: ap151
<VirtualHost *:443>
    ServerName forms.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/forms.crt
    SSLCertificateKeyFile /etc/ssl/private/forms.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap151-error.log
CustomLog ${APACHE_LOG_DIR}/ap151-access.log combined
EOF
