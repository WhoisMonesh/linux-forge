#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-assets.conf
<VirtualHost *:443>
    ServerName assets.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/assets.crt
</VirtualHost>
EOF
