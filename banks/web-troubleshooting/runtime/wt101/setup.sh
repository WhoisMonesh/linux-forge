#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-docs.conf
<VirtualHost *:80>
    ServerName docs.internal
    DocumentRoot /var/www/docs
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
