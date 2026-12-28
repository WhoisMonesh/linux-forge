#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-metrics.conf
# Apache HTTP Server VirtualHost configuration (proxy-metrics.conf)
# Track: apache-httpd | Change-ID: ap115
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /metrics http://STALE_ADDR_AP115
    ProxyPassReverse /metrics http://127.0.0.1:9254/metrics
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap115-error.log
CustomLog ${APACHE_LOG_DIR}/ap115-access.log combined
EOF
