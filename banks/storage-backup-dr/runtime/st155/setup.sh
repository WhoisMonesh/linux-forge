#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/edge.exports
# Production configuration (edge.exports | storage-backup-dr/st155)
LEGACY_DRIFT_ST155 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st155)
EOF
