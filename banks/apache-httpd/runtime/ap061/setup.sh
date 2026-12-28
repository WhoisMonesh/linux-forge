#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-accounts.conf
# Apache HTTP Server VirtualHost configuration (proxy-accounts.conf)
# Track: apache-httpd | Change-ID: ap061
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /accounts http://STALE_ADDR_AP061
    ProxyPassReverse /accounts http://127.0.0.1:9200/accounts
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap061-error.log
CustomLog ${APACHE_LOG_DIR}/ap061-access.log combined
EOF
