#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-docs.conf
# Apache HTTP Server VirtualHost configuration (proxy-docs.conf)
# Track: apache-httpd | Change-ID: ap081
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /docs http://STALE_ADDR_AP081
    ProxyPassReverse /docs http://127.0.0.1:9220/docs
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap081-error.log
CustomLog ${APACHE_LOG_DIR}/ap081-access.log combined
EOF
