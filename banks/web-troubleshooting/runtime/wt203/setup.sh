#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-analytics.conf
<VirtualHost *:443>
    ServerName analytics.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/analytics.crt
</VirtualHost>
EOF
