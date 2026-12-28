#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-hr.conf
<VirtualHost *:443>
    ServerName hr.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/hr.crt
</VirtualHost>
EOF
