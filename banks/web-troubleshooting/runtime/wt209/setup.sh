#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-blog.conf
<VirtualHost *:443>
    ServerName blog.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/blog.crt
</VirtualHost>
EOF
