#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-api.conf
<VirtualHost *:443>
    ServerName api.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/api.crt
</VirtualHost>
EOF
