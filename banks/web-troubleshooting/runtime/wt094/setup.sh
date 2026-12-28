#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-chat.conf
<VirtualHost *:80>
    ServerName chat.internal
    DocumentRoot /var/www/chat
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
