#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-finance.conf
<VirtualHost *:80>
    ServerName finance.internal
    DocumentRoot /var/www/finance
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
