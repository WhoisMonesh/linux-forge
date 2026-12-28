#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-downloads.conf
# Apache HTTP Server VirtualHost configuration (proxy-downloads.conf)
# Track: apache-httpd | Change-ID: ap082
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /downloads http://STALE_ADDR_AP082
    ProxyPassReverse /downloads http://127.0.0.1:9221/downloads
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap082-error.log
CustomLog ${APACHE_LOG_DIR}/ap082-access.log combined
EOF
