#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-cms.conf
<VirtualHost *:80>
    ServerName cms.internal
    DocumentRoot /var/www/cms
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
