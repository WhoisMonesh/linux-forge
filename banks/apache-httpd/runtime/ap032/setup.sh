#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/forum.conf
# Apache HTTP Server VirtualHost configuration (forum.conf)
# Track: apache-httpd | Change-ID: ap032
<VirtualHost *:80>
    ServerName legacy-ap032.invalid
    DocumentRoot /var/www/forum
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap032-error.log
CustomLog ${APACHE_LOG_DIR}/ap032-access.log combined
EOF
