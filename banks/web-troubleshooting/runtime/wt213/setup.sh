#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-cdn.conf
<VirtualHost *:443>
    ServerName cdn.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/cdn.crt
</VirtualHost>
EOF
