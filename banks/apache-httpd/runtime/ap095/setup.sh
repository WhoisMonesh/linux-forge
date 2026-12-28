#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-geo.conf
# Apache HTTP Server VirtualHost configuration (proxy-geo.conf)
# Track: apache-httpd | Change-ID: ap095
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /geo http://STALE_ADDR_AP095
    ProxyPassReverse /geo http://127.0.0.1:9234/geo
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap095-error.log
CustomLog ${APACHE_LOG_DIR}/ap095-access.log combined
EOF
