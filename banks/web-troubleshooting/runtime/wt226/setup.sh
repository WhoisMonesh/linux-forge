#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-export.conf
<VirtualHost *:443>
    ServerName export.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/export.crt
</VirtualHost>
EOF
