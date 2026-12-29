#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/archive-logs
# Production configuration (archive-logs | middleware-ops/m094)
deprecated_mw_val
# End managed section (m094)
EOF
