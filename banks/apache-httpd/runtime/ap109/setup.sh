#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-links.conf
# Apache HTTP Server VirtualHost configuration (proxy-links.conf)
# Track: apache-httpd | Change-ID: ap109
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /links http://STALE_ADDR_AP109
    ProxyPassReverse /links http://127.0.0.1:9248/links
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap109-error.log
CustomLog ${APACHE_LOG_DIR}/ap109-access.log combined
EOF
