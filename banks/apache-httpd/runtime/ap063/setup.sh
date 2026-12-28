#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-analytics.conf
# Apache HTTP Server VirtualHost configuration (proxy-analytics.conf)
# Track: apache-httpd | Change-ID: ap063
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /analytics http://STALE_ADDR_AP063
    ProxyPassReverse /analytics http://127.0.0.1:9202/analytics
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap063-error.log
CustomLog ${APACHE_LOG_DIR}/ap063-access.log combined
EOF
