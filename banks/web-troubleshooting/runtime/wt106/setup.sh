#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-export.conf
<VirtualHost *:80>
    ServerName export.internal
    DocumentRoot /var/www/export
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
