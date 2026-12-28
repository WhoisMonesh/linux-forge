#!/usr/bin/env bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/email.ini
# Production configuration: email.ini (uwsgi-app-config-email-uwsgi | as183)
# Track: app-servers-middleware | Environment: production
[uwsgi]
socket = 127.0.0.1:19999
processes = 4
threads = 2
vacuum = true
die-on-term = true
# End of managed configuration (as183)
EOF
