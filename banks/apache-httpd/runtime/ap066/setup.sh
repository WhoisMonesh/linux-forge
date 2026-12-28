#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-audit.conf
# Apache HTTP Server VirtualHost configuration (proxy-audit.conf)
# Track: apache-httpd | Change-ID: ap066
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /audit http://STALE_ADDR_AP066
    ProxyPassReverse /audit http://127.0.0.1:9205/audit
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap066-error.log
CustomLog ${APACHE_LOG_DIR}/ap066-access.log combined
EOF
