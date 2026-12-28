#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-chat.conf
<VirtualHost *:443>
    ServerName chat.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/chat.crt
</VirtualHost>
EOF
