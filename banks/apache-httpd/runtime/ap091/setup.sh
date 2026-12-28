#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-forms.conf
# Apache HTTP Server VirtualHost configuration (proxy-forms.conf)
# Track: apache-httpd | Change-ID: ap091
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-proxypass-reverse-for
    ProxyPass /forms http://STALE_ADDR_AP091
    ProxyPassReverse /forms http://127.0.0.1:9230/forms
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap091-error.log
CustomLog ${APACHE_LOG_DIR}/ap091-access.log combined
EOF
