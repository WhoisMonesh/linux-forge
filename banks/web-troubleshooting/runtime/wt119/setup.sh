#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-hr.conf
<VirtualHost *:80>
    ServerName hr.internal
    DocumentRoot /var/www/hr
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
