#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-dashboard.conf
# Apache HTTP Server VirtualHost configuration (proxy-dashboard.conf)
# Track: apache-httpd | Change-ID: ap079
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /dashboard http://STALE_ADDR_AP079
    ProxyPassReverse /dashboard http://127.0.0.1:9218/dashboard
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap079-error.log
CustomLog ${APACHE_LOG_DIR}/ap079-access.log combined
EOF
