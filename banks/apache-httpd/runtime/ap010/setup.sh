#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-available
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-available/booking.conf
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Apache HTTP Server VirtualHost configuration (booking.conf)
# Track: apache-httpd | Change-ID: ap010
<VirtualHost *:80>
    ServerName legacy-ap010.invalid
    DocumentRoot /var/www/booking
</VirtualHost>

# Security headers & access logging baseline
Header always set X-Content-Type-Options "nosniff"
Header always set X-Frame-Options "SAMEORIGIN"
ServerTokens Prod
TraceEnable Off
ErrorLog ${APACHE_LOG_DIR}/ap010-error.log
CustomLog ${APACHE_LOG_DIR}/ap010-access.log combined
EOF
