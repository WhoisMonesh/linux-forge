#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-members.conf
# Apache HTTP Server VirtualHost configuration (proxy-members.conf)
# Track: apache-httpd | Change-ID: ap114
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /members http://STALE_ADDR_AP114
    ProxyPassReverse /members http://127.0.0.1:9253/members
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap114-error.log
CustomLog ${APACHE_LOG_DIR}/ap114-access.log combined
EOF
