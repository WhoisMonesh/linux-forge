#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-forum.conf
<VirtualHost *:80>
    ServerName forum.internal
    DocumentRoot /var/www/forum
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
