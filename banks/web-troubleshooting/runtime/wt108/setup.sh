#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-files.conf
<VirtualHost *:80>
    ServerName files.internal
    DocumentRoot /var/www/files
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
