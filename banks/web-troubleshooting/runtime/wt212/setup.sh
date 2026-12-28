#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-catalog.conf
<VirtualHost *:443>
    ServerName catalog.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/catalog.crt
</VirtualHost>
EOF
