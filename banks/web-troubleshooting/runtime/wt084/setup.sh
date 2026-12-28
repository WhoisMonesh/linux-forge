#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-api.conf
<VirtualHost *:80>
    ServerName api.internal
    DocumentRoot /var/www/api
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
