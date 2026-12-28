#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-forum.conf
# Apache HTTP Server VirtualHost configuration (proxy-forum.conf)
# Track: apache-httpd | Change-ID: ap092
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /forum http://STALE_ADDR_AP092
    ProxyPassReverse /forum http://127.0.0.1:9231/forum
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap092-error.log
CustomLog ${APACHE_LOG_DIR}/ap092-access.log combined
EOF
