#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-feed.conf
# Apache HTTP Server VirtualHost configuration (proxy-feed.conf)
# Track: apache-httpd | Change-ID: ap087
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /feed http://STALE_ADDR_AP087
    ProxyPassReverse /feed http://127.0.0.1:9226/feed
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap087-error.log
CustomLog ${APACHE_LOG_DIR}/ap087-access.log combined
EOF
