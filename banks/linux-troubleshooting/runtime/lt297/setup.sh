#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-mesh
INVALID_CRON root /usr/local/bin/mesh.sh
EOF
