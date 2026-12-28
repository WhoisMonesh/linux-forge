#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-events.conf
<VirtualHost *:80>
    ServerName events.internal
    DocumentRoot /var/www/events
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
