#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-mobile.conf
# Apache HTTP Server VirtualHost configuration (proxy-mobile.conf)
# Track: apache-httpd | Change-ID: ap116
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /mobile http://STALE_ADDR_AP116
    ProxyPassReverse /mobile http://127.0.0.1:9255/mobile
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap116-error.log
CustomLog ${APACHE_LOG_DIR}/ap116-access.log combined
EOF
