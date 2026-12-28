#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-images.conf
# Apache HTTP Server VirtualHost configuration (proxy-images.conf)
# Track: apache-httpd | Change-ID: ap101
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /images http://STALE_ADDR_AP101
    ProxyPassReverse /images http://127.0.0.1:9240/images
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap101-error.log
CustomLog ${APACHE_LOG_DIR}/ap101-access.log combined
EOF
