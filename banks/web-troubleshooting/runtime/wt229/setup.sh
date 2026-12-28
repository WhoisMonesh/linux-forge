#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-finance.conf
<VirtualHost *:443>
    ServerName finance.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/finance.crt
</VirtualHost>
EOF
