#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-assets.conf
<VirtualHost *:80>
    ServerName assets.internal
    DocumentRoot /var/www/assets
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
