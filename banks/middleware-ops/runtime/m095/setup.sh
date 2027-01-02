#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/standup-digest
# Production configuration (standup-digest | middleware-ops/m095)
keepalive_disabled
# End managed section (m095)
EOF
