#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-erp.conf
<VirtualHost *:443>
    ServerName erp.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/erp.crt
</VirtualHost>
EOF
