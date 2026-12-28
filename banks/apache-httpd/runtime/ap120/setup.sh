#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-partner.conf
# Apache HTTP Server VirtualHost configuration (proxy-partner.conf)
# Track: apache-httpd | Change-ID: ap120
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /partner http://STALE_ADDR_AP120
    ProxyPassReverse /partner http://127.0.0.1:9259/partner
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap120-error.log
CustomLog ${APACHE_LOG_DIR}/ap120-access.log combined
EOF
