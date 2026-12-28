#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-data.conf
# Apache HTTP Server VirtualHost configuration (proxy-data.conf)
# Track: apache-httpd | Change-ID: ap080
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /data http://STALE_ADDR_AP080
    ProxyPassReverse /data http://127.0.0.1:9219/data
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap080-error.log
CustomLog ${APACHE_LOG_DIR}/ap080-access.log combined
EOF
