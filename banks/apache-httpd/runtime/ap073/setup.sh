#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-cdn.conf
# Apache HTTP Server VirtualHost configuration (proxy-cdn.conf)
# Track: apache-httpd | Change-ID: ap073
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /cdn http://STALE_ADDR_AP073
    ProxyPassReverse /cdn http://127.0.0.1:9212/cdn
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap073-error.log
CustomLog ${APACHE_LOG_DIR}/ap073-access.log combined
EOF
