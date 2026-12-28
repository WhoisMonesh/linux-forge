#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-geo.conf
<VirtualHost *:443>
    ServerName geo.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/geo.crt
</VirtualHost>
EOF
