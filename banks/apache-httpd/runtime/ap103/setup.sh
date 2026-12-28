#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-inventory.conf
# Apache HTTP Server VirtualHost configuration (proxy-inventory.conf)
# Track: apache-httpd | Change-ID: ap103
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /inventory http://STALE_ADDR_AP103
    ProxyPassReverse /inventory http://127.0.0.1:9242/inventory
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap103-error.log
CustomLog ${APACHE_LOG_DIR}/ap103-access.log combined
EOF
