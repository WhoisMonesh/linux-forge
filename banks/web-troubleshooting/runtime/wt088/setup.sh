#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-billing.conf
<VirtualHost *:80>
    ServerName billing.internal
    DocumentRoot /var/www/billing
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
