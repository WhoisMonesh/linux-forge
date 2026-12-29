#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/identity-ssl.conf
# Apache HTTP Server VirtualHost configuration (identity-ssl.conf)
# Track: apache-httpd | Change-ID: ap160
<VirtualHost *:443>
    ServerName identity.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/identity.crt
    SSLCertificateKeyFile /etc/ssl/private/identity.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap160-error.log
CustomLog ${APACHE_LOG_DIR}/ap160-access.log combined
EOF
