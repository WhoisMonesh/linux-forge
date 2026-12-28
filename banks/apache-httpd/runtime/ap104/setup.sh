#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-invoice.conf
# Apache HTTP Server VirtualHost configuration (proxy-invoice.conf)
# Track: apache-httpd | Change-ID: ap104
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /invoice http://STALE_ADDR_AP104
    ProxyPassReverse /invoice http://127.0.0.1:9243/invoice
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap104-error.log
CustomLog ${APACHE_LOG_DIR}/ap104-access.log combined
EOF
