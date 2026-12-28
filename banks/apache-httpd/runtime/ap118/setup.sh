#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-oauth.conf
# Apache HTTP Server VirtualHost configuration (proxy-oauth.conf)
# Track: apache-httpd | Change-ID: ap118
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /oauth http://STALE_ADDR_AP118
    ProxyPassReverse /oauth http://127.0.0.1:9257/oauth
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap118-error.log
CustomLog ${APACHE_LOG_DIR}/ap118-access.log combined
EOF
