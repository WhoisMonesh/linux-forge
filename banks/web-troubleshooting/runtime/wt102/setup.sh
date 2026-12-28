#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-downloads.conf
<VirtualHost *:80>
    ServerName downloads.internal
    DocumentRoot /var/www/downloads
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
