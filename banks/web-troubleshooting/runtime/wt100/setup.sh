#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-data.conf
<VirtualHost *:80>
    ServerName data.internal
    DocumentRoot /var/www/data
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
