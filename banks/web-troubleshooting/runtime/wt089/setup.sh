#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-blog.conf
<VirtualHost *:80>
    ServerName blog.internal
    DocumentRoot /var/www/blog
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
