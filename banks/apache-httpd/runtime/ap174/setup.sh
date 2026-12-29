#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/members-ssl.conf
# Apache HTTP Server VirtualHost configuration (members-ssl.conf)
# Track: apache-httpd | Change-ID: ap174
<VirtualHost *:443>
    ServerName members.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/members.crt
    SSLCertificateKeyFile /etc/ssl/private/members.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap174-error.log
CustomLog ${APACHE_LOG_DIR}/ap174-access.log combined
EOF
