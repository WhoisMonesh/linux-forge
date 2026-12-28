#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-cart.conf
# Apache HTTP Server VirtualHost configuration (proxy-cart.conf)
# Track: apache-httpd | Change-ID: ap071
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /cart http://STALE_ADDR_AP071
    ProxyPassReverse /cart http://127.0.0.1:9210/cart
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap071-error.log
CustomLog ${APACHE_LOG_DIR}/ap071-access.log combined
EOF
