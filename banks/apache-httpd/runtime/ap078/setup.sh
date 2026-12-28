#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-crm.conf
# Apache HTTP Server VirtualHost configuration (proxy-crm.conf)
# Track: apache-httpd | Change-ID: ap078
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /crm http://STALE_ADDR_AP078
    ProxyPassReverse /crm http://127.0.0.1:9217/crm
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap078-error.log
CustomLog ${APACHE_LOG_DIR}/ap078-access.log combined
EOF
