#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-blog.conf
# Apache HTTP Server VirtualHost configuration (proxy-blog.conf)
# Track: apache-httpd | Change-ID: ap069
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /blog http://STALE_ADDR_AP069
    ProxyPassReverse /blog http://127.0.0.1:9208/blog
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap069-error.log
CustomLog ${APACHE_LOG_DIR}/ap069-access.log combined
EOF
