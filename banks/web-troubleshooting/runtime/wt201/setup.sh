#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-accounts.conf
<VirtualHost *:443>
    ServerName accounts.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/accounts.crt
</VirtualHost>
EOF
