#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-gateway.conf
<VirtualHost *:443>
    ServerName gateway.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/gateway.crt
</VirtualHost>
EOF
