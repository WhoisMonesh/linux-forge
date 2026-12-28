#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-dashboard.conf
<VirtualHost *:80>
    ServerName dashboard.internal
    DocumentRoot /var/www/dashboard
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
