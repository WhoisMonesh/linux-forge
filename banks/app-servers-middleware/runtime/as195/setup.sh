#!/usr/bin/env bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/geo.ini
# Production configuration: geo.ini (uwsgi-app-config-geo-uwsgi | as195)
# Track: app-servers-middleware | Environment: production
[uwsgi]
socket = 127.0.0.1:19999
processes = 4
threads = 2
vacuum = true
die-on-term = true
# End of managed configuration (as195)
EOF
