#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-fraud.conf
<VirtualHost *:443>
    ServerName fraud.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/fraud.crt
</VirtualHost>
EOF
