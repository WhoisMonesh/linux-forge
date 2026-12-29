#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/oauth-ssl.conf
# Apache HTTP Server VirtualHost configuration (oauth-ssl.conf)
# Track: apache-httpd | Change-ID: ap178
<VirtualHost *:443>
    ServerName oauth.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/oauth.crt
    SSLCertificateKeyFile /etc/ssl/private/oauth.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap178-error.log
CustomLog ${APACHE_LOG_DIR}/ap178-access.log combined
EOF
