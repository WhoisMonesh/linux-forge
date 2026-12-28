#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-booking.conf
<VirtualHost *:443>
    ServerName booking.internal
    SSLEngine off
    SSLCertificateFile /etc/ssl/certs/booking.crt
</VirtualHost>
EOF
