#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-feed.conf
<VirtualHost *:443>
    ServerName feed.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/feed.crt
</VirtualHost>
EOF
