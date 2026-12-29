#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/api-probe
# Production configuration (api-probe | middleware-ops/m086)
deprecated_mw_val
# End managed section (m086)
EOF
