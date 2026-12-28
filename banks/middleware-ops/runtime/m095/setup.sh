#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/standup-digest
# Production configuration (standup-digest | middleware-ops/m095)
LEGACY_DRIFT_M095
# End managed section (m095)
EOF
