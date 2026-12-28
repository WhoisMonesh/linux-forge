#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-dashboard.conf
<VirtualHost *:443>
    ServerName dashboard.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/dashboard.crt
</VirtualHost>
EOF
