#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-jobs.conf
# Apache HTTP Server VirtualHost configuration (proxy-jobs.conf)
# Track: apache-httpd | Change-ID: ap105
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /jobs http://STALE_ADDR_AP105
    ProxyPassReverse /jobs http://127.0.0.1:9244/jobs
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap105-error.log
CustomLog ${APACHE_LOG_DIR}/ap105-access.log combined
EOF
