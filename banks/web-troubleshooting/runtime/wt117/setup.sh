#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-grpc.conf
<VirtualHost *:80>
    ServerName grpc.internal
    DocumentRoot /var/www/grpc
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
