#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-config.conf
<VirtualHost *:443>
    ServerName config.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/config.crt
</VirtualHost>
EOF
