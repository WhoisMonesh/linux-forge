#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-audit.conf
<VirtualHost *:80>
    ServerName audit.internal
    DocumentRoot /var/www/audit
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
