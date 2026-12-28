#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-config.conf
<VirtualHost *:80>
    ServerName config.internal
    DocumentRoot /var/www/config
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
