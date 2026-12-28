#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-email.conf
<VirtualHost *:443>
    ServerName email.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/email.crt
</VirtualHost>
EOF
