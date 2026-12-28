#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-files.conf
# Apache HTTP Server VirtualHost configuration (proxy-files.conf)
# Track: apache-httpd | Change-ID: ap088
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /files http://STALE_ADDR_AP088
    ProxyPassReverse /files http://127.0.0.1:9227/files
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap088-error.log
CustomLog ${APACHE_LOG_DIR}/ap088-access.log combined
EOF
