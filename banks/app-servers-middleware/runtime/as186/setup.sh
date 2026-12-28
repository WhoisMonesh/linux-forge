#!/usr/bin/env bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/export.ini
# Production configuration: export.ini (uwsgi-app-config-export-uwsg | as186)
# Track: app-servers-middleware | Environment: production
[uwsgi]
socket = 127.0.0.1:19999
processes = 4
threads = 2
vacuum = true
die-on-term = true
# End of managed configuration (as186)
EOF
