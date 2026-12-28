#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-events.conf
<VirtualHost *:443>
    ServerName events.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/events.crt
</VirtualHost>
EOF
