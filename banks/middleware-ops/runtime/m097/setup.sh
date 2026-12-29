#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/audit-export
# Production configuration (audit-export | middleware-ops/m097)
deprecated_mw_val
# End managed section (m097)
EOF
