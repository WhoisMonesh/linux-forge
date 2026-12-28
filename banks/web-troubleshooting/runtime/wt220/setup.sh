#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-data.conf
<VirtualHost *:443>
    ServerName data.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/data.crt
</VirtualHost>
EOF
