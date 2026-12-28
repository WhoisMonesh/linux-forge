#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-api.conf
# Apache HTTP Server VirtualHost configuration (proxy-api.conf)
# Track: apache-httpd | Change-ID: ap064
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /api http://STALE_ADDR_AP064
    ProxyPassReverse /api http://127.0.0.1:9203/api
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap064-error.log
CustomLog ${APACHE_LOG_DIR}/ap064-access.log combined
EOF
