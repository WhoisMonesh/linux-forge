#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-checkout.conf
# Apache HTTP Server VirtualHost configuration (proxy-checkout.conf)
# Track: apache-httpd | Change-ID: ap075
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /checkout http://STALE_ADDR_AP075
    ProxyPassReverse /checkout http://127.0.0.1:9214/checkout
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap075-error.log
CustomLog ${APACHE_LOG_DIR}/ap075-access.log combined
EOF
