#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-audit.conf
<VirtualHost *:443>
    ServerName audit.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/audit.crt
</VirtualHost>
EOF
