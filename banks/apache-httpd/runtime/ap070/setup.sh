#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-booking.conf
# Apache HTTP Server VirtualHost configuration (proxy-booking.conf)
# Track: apache-httpd | Change-ID: ap070
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /booking http://STALE_ADDR_AP070
    ProxyPassReverse /booking http://127.0.0.1:9209/booking
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap070-error.log
CustomLog ${APACHE_LOG_DIR}/ap070-access.log combined
EOF
