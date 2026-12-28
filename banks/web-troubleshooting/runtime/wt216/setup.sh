#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-cms.conf
<VirtualHost *:443>
    ServerName cms.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/cms.crt
</VirtualHost>
EOF
