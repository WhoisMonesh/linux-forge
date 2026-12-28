#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-checkout.conf
<VirtualHost *:80>
    ServerName checkout.internal
    DocumentRoot /var/www/checkout
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
