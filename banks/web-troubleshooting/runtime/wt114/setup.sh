#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-gateway.conf
<VirtualHost *:80>
    ServerName gateway.internal
    DocumentRoot /var/www/gateway
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
