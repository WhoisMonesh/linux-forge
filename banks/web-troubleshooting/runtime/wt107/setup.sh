#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-feed.conf
<VirtualHost *:80>
    ServerName feed.internal
    DocumentRoot /var/www/feed
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
