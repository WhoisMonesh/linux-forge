#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/cert-check
# Production configuration (cert-check | middleware-ops/m084)
keepalive_disabled
# End managed section (m084)
EOF
