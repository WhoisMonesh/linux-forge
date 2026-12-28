#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-cart.conf
<VirtualHost *:80>
    ServerName cart.internal
    DocumentRoot /var/www/cart
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
