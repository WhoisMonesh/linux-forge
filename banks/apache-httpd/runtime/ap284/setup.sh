#!/usr/bin/env bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/sec-invoice.conf
# Apache HTTP Server VirtualHost configuration (sec-invoice.conf)
# Track: apache-httpd | Change-ID: ap284
<VirtualHost *:80>
    ServerAdmin webmaster@corp.internal
    # Managed config for apache-security-headers-limi
    <Directory /var/www/invoice>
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
ErrorLog ${APACHE_LOG_DIR}/ap284-error.log
CustomLog ${APACHE_LOG_DIR}/ap284-access.log combined
EOF
