#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-admin.conf
# Apache HTTP Server VirtualHost configuration (proxy-admin.conf)
# Track: apache-httpd | Change-ID: ap062
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /admin http://STALE_ADDR_AP062
    ProxyPassReverse /admin http://127.0.0.1:9201/admin
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap062-error.log
CustomLog ${APACHE_LOG_DIR}/ap062-access.log combined
EOF
