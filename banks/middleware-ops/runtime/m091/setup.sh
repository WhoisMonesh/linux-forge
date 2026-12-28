#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/tmp-prune
# Production configuration (tmp-prune | middleware-ops/m091)
LEGACY_DRIFT_M091
# End managed section (m091)
EOF
