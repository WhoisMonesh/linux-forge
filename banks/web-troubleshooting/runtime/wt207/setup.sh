#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-auth.conf
<VirtualHost *:443>
    ServerName auth.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/auth.crt
</VirtualHost>
EOF
