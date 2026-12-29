#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/disk-watch
# Production configuration (disk-watch | middleware-ops/m087)
deprecated_mw_val
# End managed section (m087)
EOF
