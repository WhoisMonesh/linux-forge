#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-geo.conf
<VirtualHost *:80>
    ServerName geo.internal
    DocumentRoot /var/www/geo
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
