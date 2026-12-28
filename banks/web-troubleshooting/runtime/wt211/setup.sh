#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-cart.conf
<VirtualHost *:443>
    ServerName cart.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/cart.crt
</VirtualHost>
EOF
