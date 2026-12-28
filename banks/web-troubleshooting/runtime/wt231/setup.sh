#!/usr/bin/env bash
mkdir -p /etc/apache2/sites-enabled
cat <<'EOF' > /etc/apache2/sites-enabled/fixssl-forms.conf
SSLEngine off
EOF
