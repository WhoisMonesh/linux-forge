#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-legal.conf
# Apache HTTP Server VirtualHost configuration (proxy-legal.conf)
# Track: apache-httpd | Change-ID: ap108
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /legal http://STALE_ADDR_AP108
    ProxyPassReverse /legal http://127.0.0.1:9247/legal
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap108-error.log
CustomLog ${APACHE_LOG_DIR}/ap108-access.log combined
EOF
