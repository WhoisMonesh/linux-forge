#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-kiosk.conf
# Apache HTTP Server VirtualHost configuration (proxy-kiosk.conf)
# Track: apache-httpd | Change-ID: ap106
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /kiosk http://STALE_ADDR_AP106
    ProxyPassReverse /kiosk http://127.0.0.1:9245/kiosk
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap106-error.log
CustomLog ${APACHE_LOG_DIR}/ap106-access.log combined
EOF
