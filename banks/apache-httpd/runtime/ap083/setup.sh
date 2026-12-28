#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-email.conf
# Apache HTTP Server VirtualHost configuration (proxy-email.conf)
# Track: apache-httpd | Change-ID: ap083
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /email http://STALE_ADDR_AP083
    ProxyPassReverse /email http://127.0.0.1:9222/email
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap083-error.log
CustomLog ${APACHE_LOG_DIR}/ap083-access.log combined
EOF
