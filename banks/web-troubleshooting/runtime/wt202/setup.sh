#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-admin.conf
<VirtualHost *:443>
    ServerName admin.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/admin.crt
</VirtualHost>
EOF
