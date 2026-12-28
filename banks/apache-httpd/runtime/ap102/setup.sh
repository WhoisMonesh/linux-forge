#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-ingest.conf
# Apache HTTP Server VirtualHost configuration (proxy-ingest.conf)
# Track: apache-httpd | Change-ID: ap102
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /ingest http://STALE_ADDR_AP102
    ProxyPassReverse /ingest http://127.0.0.1:9241/ingest
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap102-error.log
CustomLog ${APACHE_LOG_DIR}/ap102-access.log combined
EOF
