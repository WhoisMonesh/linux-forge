#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-files.conf
<VirtualHost *:443>
    ServerName files.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/files.crt
</VirtualHost>
EOF
