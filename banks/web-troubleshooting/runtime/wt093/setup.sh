#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-cdn.conf
<VirtualHost *:80>
    ServerName cdn.internal
    DocumentRoot /var/www/cdn
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
