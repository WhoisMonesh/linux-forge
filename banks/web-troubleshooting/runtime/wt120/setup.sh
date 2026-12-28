#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-identity.conf
<VirtualHost *:80>
    ServerName identity.internal
    DocumentRoot /var/www/identity
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
