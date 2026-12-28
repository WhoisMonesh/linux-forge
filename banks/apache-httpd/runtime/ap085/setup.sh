#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-events.conf
# Apache HTTP Server VirtualHost configuration (proxy-events.conf)
# Track: apache-httpd | Change-ID: ap085
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /events http://STALE_ADDR_AP085
    ProxyPassReverse /events http://127.0.0.1:9224/events
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap085-error.log
CustomLog ${APACHE_LOG_DIR}/ap085-access.log combined
EOF
