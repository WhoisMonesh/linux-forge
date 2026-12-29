#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/sec-orders.conf
# Apache HTTP Server VirtualHost configuration (sec-orders.conf)
# Track: apache-httpd | Change-ID: ap299
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-security-headers-limi
    <Directory /var/www/orders>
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
ErrorLog ${APACHE_LOG_DIR}/ap299-error.log
CustomLog ${APACHE_LOG_DIR}/ap299-access.log combined
EOF
