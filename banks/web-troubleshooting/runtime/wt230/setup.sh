#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-flags.conf
<VirtualHost *:443>
    ServerName flags.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/flags.crt
</VirtualHost>
EOF
