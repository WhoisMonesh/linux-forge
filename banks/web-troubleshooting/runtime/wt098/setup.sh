#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-crm.conf
<VirtualHost *:80>
    ServerName crm.internal
    DocumentRoot /var/www/crm
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
