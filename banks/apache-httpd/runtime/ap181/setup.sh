#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/rewrite-accounts.conf
# Apache HTTP Server VirtualHost configuration (rewrite-accounts.conf)
# Track: apache-httpd | Change-ID: ap181
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-rewrite-http-to-https
    RewriteEngine On
    RewriteCond %{HTTP_HOST} ^accounts\.corp\.internal$
    RewriteRule ^/(.*)$ old_apache_directive$1 [R=301,L]
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap181-error.log
CustomLog ${APACHE_LOG_DIR}/ap181-access.log combined
EOF
