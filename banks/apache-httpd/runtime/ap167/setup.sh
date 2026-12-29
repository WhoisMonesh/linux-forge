#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
cat <<'EOF' > /etc/apache2/sites-available/ledger-ssl.conf
# Apache HTTP Server VirtualHost configuration (ledger-ssl.conf)
# Track: apache-httpd | Change-ID: ap167
<VirtualHost *:443>
    ServerName ledger.corp.internal
    SSLEngine on
    SSLProtocol TLSv1 SSLv3
    SSLCertificateFile /etc/ssl/certs/ledger.crt
    SSLCertificateKeyFile /etc/ssl/private/ledger.key
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap167-error.log
CustomLog ${APACHE_LOG_DIR}/ap167-access.log combined
EOF
