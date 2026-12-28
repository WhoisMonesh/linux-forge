#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-accounts.conf
<VirtualHost *:80>
    ServerName accounts.internal
    DocumentRoot /var/www/accounts
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
