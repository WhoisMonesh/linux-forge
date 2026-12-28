#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-crm.conf
<VirtualHost *:443>
    ServerName crm.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/crm.crt
</VirtualHost>
EOF
