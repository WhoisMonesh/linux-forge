#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-cms.conf
# Apache HTTP Server VirtualHost configuration (proxy-cms.conf)
# Track: apache-httpd | Change-ID: ap076
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /cms http://STALE_ADDR_AP076
    ProxyPassReverse /cms http://127.0.0.1:9215/cms
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap076-error.log
CustomLog ${APACHE_LOG_DIR}/ap076-access.log combined
EOF
