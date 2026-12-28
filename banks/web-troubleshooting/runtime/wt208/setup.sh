#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-billing.conf
<VirtualHost *:443>
    ServerName billing.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/billing.crt
</VirtualHost>
EOF
