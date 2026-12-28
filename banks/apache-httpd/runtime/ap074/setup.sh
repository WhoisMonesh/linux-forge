#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-chat.conf
# Apache HTTP Server VirtualHost configuration (proxy-chat.conf)
# Track: apache-httpd | Change-ID: ap074
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /chat http://STALE_ADDR_AP074
    ProxyPassReverse /chat http://127.0.0.1:9213/chat
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap074-error.log
CustomLog ${APACHE_LOG_DIR}/ap074-access.log combined
EOF
