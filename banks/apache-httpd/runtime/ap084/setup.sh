#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-erp.conf
# Apache HTTP Server VirtualHost configuration (proxy-erp.conf)
# Track: apache-httpd | Change-ID: ap084
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /erp http://STALE_ADDR_AP084
    ProxyPassReverse /erp http://127.0.0.1:9223/erp
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap084-error.log
CustomLog ${APACHE_LOG_DIR}/ap084-access.log combined
EOF
