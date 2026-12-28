#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-hr.conf
# Apache HTTP Server VirtualHost configuration (proxy-hr.conf)
# Track: apache-httpd | Change-ID: ap099
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /hr http://STALE_ADDR_AP099
    ProxyPassReverse /hr http://127.0.0.1:9238/hr
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap099-error.log
CustomLog ${APACHE_LOG_DIR}/ap099-access.log combined
EOF
