#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-export.conf
# Apache HTTP Server VirtualHost configuration (proxy-export.conf)
# Track: apache-httpd | Change-ID: ap086
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /export http://STALE_ADDR_AP086
    ProxyPassReverse /export http://127.0.0.1:9225/export
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap086-error.log
CustomLog ${APACHE_LOG_DIR}/ap086-access.log combined
EOF
