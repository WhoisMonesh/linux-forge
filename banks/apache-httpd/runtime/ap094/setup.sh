#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-gateway.conf
# Apache HTTP Server VirtualHost configuration (proxy-gateway.conf)
# Track: apache-httpd | Change-ID: ap094
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /gateway http://STALE_ADDR_AP094
    ProxyPassReverse /gateway http://127.0.0.1:9233/gateway
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap094-error.log
CustomLog ${APACHE_LOG_DIR}/ap094-access.log combined
EOF
