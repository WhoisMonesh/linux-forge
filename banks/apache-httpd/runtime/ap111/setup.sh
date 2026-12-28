#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-mail.conf
# Apache HTTP Server VirtualHost configuration (proxy-mail.conf)
# Track: apache-httpd | Change-ID: ap111
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /mail http://STALE_ADDR_AP111
    ProxyPassReverse /mail http://127.0.0.1:9250/mail
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap111-error.log
CustomLog ${APACHE_LOG_DIR}/ap111-access.log combined
EOF
