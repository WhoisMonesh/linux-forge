#!/usr/bin/env bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/fraud.ini
# Production configuration: fraud.ini (uwsgi-app-config-fraud-uwsgi | as193)
# Track: app-servers-middleware | Environment: production
[uwsgi]
socket = 127.0.0.1:19999
processes = 4
threads = 2
vacuum = true
die-on-term = true
# End of managed configuration (as193)
EOF
