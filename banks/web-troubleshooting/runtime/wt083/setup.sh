#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-analytics.conf
<VirtualHost *:80>
    ServerName analytics.internal
    DocumentRoot /var/www/analytics
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
