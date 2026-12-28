#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-forms.conf
<VirtualHost *:443>
    ServerName forms.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/forms.crt
</VirtualHost>
EOF
