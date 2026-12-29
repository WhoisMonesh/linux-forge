#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/sec-mobile.conf
# Apache HTTP Server VirtualHost configuration (sec-mobile.conf)
# Track: apache-httpd | Change-ID: ap296
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-security-headers-limi
    <Directory /var/www/mobile>
        old_apache_directive -FollowSymLinks
        Header always set X-Content-Type-Options nosniff
        Header always set X-Frame-Options DENY
    </Directory>
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap296-error.log
CustomLog ${APACHE_LOG_DIR}/ap296-access.log combined
EOF
