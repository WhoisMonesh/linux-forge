#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-helpdesk.conf
<VirtualHost *:80>
    ServerName helpdesk.internal
    DocumentRoot /var/www/helpdesk
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
