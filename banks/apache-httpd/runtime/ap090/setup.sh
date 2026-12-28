#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-flags.conf
# Apache HTTP Server VirtualHost configuration (proxy-flags.conf)
# Track: apache-httpd | Change-ID: ap090
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /flags http://STALE_ADDR_AP090
    ProxyPassReverse /flags http://127.0.0.1:9229/flags
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap090-error.log
CustomLog ${APACHE_LOG_DIR}/ap090-access.log combined
EOF
