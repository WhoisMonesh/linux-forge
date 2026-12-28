#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-helpdesk.conf
<VirtualHost *:443>
    ServerName helpdesk.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/helpdesk.crt
</VirtualHost>
EOF
