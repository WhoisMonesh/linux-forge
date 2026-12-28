#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-flags.conf
<VirtualHost *:80>
    ServerName flags.internal
    DocumentRoot /var/www/flags
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
