#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-email.conf
<VirtualHost *:80>
    ServerName email.internal
    DocumentRoot /var/www/email
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
