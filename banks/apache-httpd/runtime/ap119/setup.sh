#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-orders.conf
# Apache HTTP Server VirtualHost configuration (proxy-orders.conf)
# Track: apache-httpd | Change-ID: ap119
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /orders http://STALE_ADDR_AP119
    ProxyPassReverse /orders http://127.0.0.1:9258/orders
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap119-error.log
CustomLog ${APACHE_LOG_DIR}/ap119-access.log combined
EOF
