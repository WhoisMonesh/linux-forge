#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/graphql-ssl.conf
# Apache HTTP Server VirtualHost configuration (graphql-ssl.conf)
# Track: apache-httpd | Change-ID: ap156
<VirtualHost *:443>
    ServerName graphql.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/graphql.crt
    SSLCertificateKeyFile /etc/ssl/private/graphql.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap156-error.log
CustomLog ${APACHE_LOG_DIR}/ap156-access.log combined
EOF
