#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/apt-report
# Production configuration (apt-report | middleware-ops/m093)
deprecated_mw_val
# End managed section (m093)
EOF
