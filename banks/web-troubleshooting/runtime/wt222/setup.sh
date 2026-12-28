#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-downloads.conf
<VirtualHost *:443>
    ServerName downloads.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/downloads.crt
</VirtualHost>
EOF
