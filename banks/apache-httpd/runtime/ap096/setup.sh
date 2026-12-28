#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-graphql.conf
# Apache HTTP Server VirtualHost configuration (proxy-graphql.conf)
# Track: apache-httpd | Change-ID: ap096
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /graphql http://STALE_ADDR_AP096
    ProxyPassReverse /graphql http://127.0.0.1:9235/graphql
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap096-error.log
CustomLog ${APACHE_LOG_DIR}/ap096-access.log combined
EOF
