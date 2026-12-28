#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-catalog.conf
# Apache HTTP Server VirtualHost configuration (proxy-catalog.conf)
# Track: apache-httpd | Change-ID: ap072
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /catalog http://STALE_ADDR_AP072
    ProxyPassReverse /catalog http://127.0.0.1:9211/catalog
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap072-error.log
CustomLog ${APACHE_LOG_DIR}/ap072-access.log combined
EOF
