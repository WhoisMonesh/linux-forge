#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/auth-ssl.conf
# Apache HTTP Server VirtualHost configuration (auth-ssl.conf)
# Track: apache-httpd | Change-ID: ap127
<VirtualHost *:443>
    ServerName auth.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/auth.crt
    SSLCertificateKeyFile /etc/ssl/private/auth.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap127-error.log
CustomLog ${APACHE_LOG_DIR}/ap127-access.log combined
EOF
