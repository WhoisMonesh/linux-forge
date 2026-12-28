#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-booking.conf
<VirtualHost *:80>
    ServerName booking.internal
    DocumentRoot /var/www/booking
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
