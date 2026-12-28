#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-config.conf
# Apache HTTP Server VirtualHost configuration (proxy-config.conf)
# Track: apache-httpd | Change-ID: ap077
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /config http://STALE_ADDR_AP077
    ProxyPassReverse /config http://127.0.0.1:9216/config
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap077-error.log
CustomLog ${APACHE_LOG_DIR}/ap077-access.log combined
EOF
