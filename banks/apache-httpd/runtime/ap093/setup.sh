#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-fraud.conf
# Apache HTTP Server VirtualHost configuration (proxy-fraud.conf)
# Track: apache-httpd | Change-ID: ap093
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /fraud http://STALE_ADDR_AP093
    ProxyPassReverse /fraud http://127.0.0.1:9232/fraud
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap093-error.log
CustomLog ${APACHE_LOG_DIR}/ap093-access.log combined
EOF
