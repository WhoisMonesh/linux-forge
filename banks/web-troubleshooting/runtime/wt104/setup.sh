#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-erp.conf
<VirtualHost *:80>
    ServerName erp.internal
    DocumentRoot /var/www/erp
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
