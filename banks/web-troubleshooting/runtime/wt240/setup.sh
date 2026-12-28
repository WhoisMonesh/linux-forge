#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-identity.conf
<VirtualHost *:443>
    ServerName identity.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/identity.crt
</VirtualHost>
EOF
