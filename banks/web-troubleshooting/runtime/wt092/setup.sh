#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-catalog.conf
<VirtualHost *:80>
    ServerName catalog.internal
    DocumentRoot /var/www/catalog
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
