#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-ledger.conf
# Apache HTTP Server VirtualHost configuration (proxy-ledger.conf)
# Track: apache-httpd | Change-ID: ap107
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /ledger http://STALE_ADDR_AP107
    ProxyPassReverse /ledger http://127.0.0.1:9246/ledger
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap107-error.log
CustomLog ${APACHE_LOG_DIR}/ap107-access.log combined
EOF
