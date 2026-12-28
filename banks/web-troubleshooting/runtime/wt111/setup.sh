#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixsyn-forms.conf
<VirtualHost *:80>
    ServerName forms.internal
    DocumentRoot /var/www/forms
    BROKEN_DIRECTIVE on
</VirtualHost>
EOF
