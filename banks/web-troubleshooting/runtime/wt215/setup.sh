#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-checkout.conf
<VirtualHost *:443>
    ServerName checkout.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/checkout.crt
</VirtualHost>
EOF
