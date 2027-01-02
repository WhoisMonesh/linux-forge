#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/tmp-prune
# Production configuration (tmp-prune | middleware-ops/m091)
keepalive_disabled
# End managed section (m091)
EOF
