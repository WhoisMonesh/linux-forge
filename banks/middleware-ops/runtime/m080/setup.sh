#!/usr/bin/env bash
mkdir -p /etc/systemd/journald.conf.d
cat <<'EOF' > /etc/systemd/journald.conf.d/retention.conf
# Production configuration: retention.conf (set-14-day-journald-retentio | m080)
# Track: middleware-ops | Environment: production
keepalive_disabled
# End of managed configuration (m080)
EOF
