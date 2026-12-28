#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-media.conf
# Apache HTTP Server VirtualHost configuration (proxy-media.conf)
# Track: apache-httpd | Change-ID: ap113
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /media http://STALE_ADDR_AP113
    ProxyPassReverse /media http://127.0.0.1:9252/media
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap113-error.log
CustomLog ${APACHE_LOG_DIR}/ap113-access.log combined
EOF
