#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-auth.conf
<VirtualHost *:80>
    ServerName auth.internal
    DocumentRoot /var/www/auth
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
