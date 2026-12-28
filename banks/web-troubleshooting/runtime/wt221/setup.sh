#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-docs.conf
<VirtualHost *:443>
    ServerName docs.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/docs.crt
</VirtualHost>
EOF
