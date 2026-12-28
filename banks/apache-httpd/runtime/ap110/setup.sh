#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-loyalty.conf
# Apache HTTP Server VirtualHost configuration (proxy-loyalty.conf)
# Track: apache-httpd | Change-ID: ap110
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /loyalty http://STALE_ADDR_AP110
    ProxyPassReverse /loyalty http://127.0.0.1:9249/loyalty
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap110-error.log
CustomLog ${APACHE_LOG_DIR}/ap110-access.log combined
EOF
