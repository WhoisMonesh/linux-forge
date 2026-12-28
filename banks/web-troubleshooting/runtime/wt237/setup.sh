#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-grpc.conf
<VirtualHost *:443>
    ServerName grpc.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/grpc.crt
</VirtualHost>
EOF
