#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-auth.conf
# Apache HTTP Server VirtualHost configuration (proxy-auth.conf)
# Track: apache-httpd | Change-ID: ap067
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /auth http://STALE_ADDR_AP067
    ProxyPassReverse /auth http://127.0.0.1:9206/auth
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap067-error.log
CustomLog ${APACHE_LOG_DIR}/ap067-access.log combined
EOF
