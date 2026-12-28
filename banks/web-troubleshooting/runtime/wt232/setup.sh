#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-forum.conf
<VirtualHost *:443>
    ServerName forum.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/forum.crt
</VirtualHost>
EOF
