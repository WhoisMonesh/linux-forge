#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-graphql.conf
<VirtualHost *:443>
    ServerName graphql.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/graphql.crt
</VirtualHost>
EOF
