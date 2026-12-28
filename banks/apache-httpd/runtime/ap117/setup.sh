#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-notify.conf
# Apache HTTP Server VirtualHost configuration (proxy-notify.conf)
# Track: apache-httpd | Change-ID: ap117
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /notify http://STALE_ADDR_AP117
    ProxyPassReverse /notify http://127.0.0.1:9256/notify
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap117-error.log
CustomLog ${APACHE_LOG_DIR}/ap117-access.log combined
EOF
