#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-admin.conf
<VirtualHost *:80>
    ServerName admin.internal
    DocumentRoot /var/www/admin
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
