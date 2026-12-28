#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-fraud.conf
<VirtualHost *:80>
    ServerName fraud.internal
    DocumentRoot /var/www/fraud
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
