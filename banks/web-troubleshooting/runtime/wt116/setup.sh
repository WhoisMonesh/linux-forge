#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-graphql.conf
<VirtualHost *:80>
    ServerName graphql.internal
    DocumentRoot /var/www/graphql
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
