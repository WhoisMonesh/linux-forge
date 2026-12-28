#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-finance.conf
# Apache HTTP Server VirtualHost configuration (proxy-finance.conf)
# Track: apache-httpd | Change-ID: ap089
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /finance http://STALE_ADDR_AP089
    ProxyPassReverse /finance http://127.0.0.1:9228/finance
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap089-error.log
CustomLog ${APACHE_LOG_DIR}/ap089-access.log combined
EOF
