#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-helpdesk.conf
# Apache HTTP Server VirtualHost configuration (proxy-helpdesk.conf)
# Track: apache-httpd | Change-ID: ap098
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /helpdesk http://STALE_ADDR_AP098
    ProxyPassReverse /helpdesk http://127.0.0.1:9237/helpdesk
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap098-error.log
CustomLog ${APACHE_LOG_DIR}/ap098-access.log combined
EOF
