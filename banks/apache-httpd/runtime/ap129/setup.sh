#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/blog-ssl.conf
# Apache HTTP Server VirtualHost configuration (blog-ssl.conf)
# Track: apache-httpd | Change-ID: ap129
<VirtualHost *:443>
    ServerName blog.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/blog.crt
    SSLCertificateKeyFile /etc/ssl/private/blog.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap129-error.log
CustomLog ${APACHE_LOG_DIR}/ap129-access.log combined
EOF
