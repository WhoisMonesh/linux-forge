#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-identity.conf
# Apache HTTP Server VirtualHost configuration (proxy-identity.conf)
# Track: apache-httpd | Change-ID: ap100
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /identity http://STALE_ADDR_AP100
    ProxyPassReverse /identity http://127.0.0.1:9239/identity
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap100-error.log
CustomLog ${APACHE_LOG_DIR}/ap100-access.log combined
EOF
