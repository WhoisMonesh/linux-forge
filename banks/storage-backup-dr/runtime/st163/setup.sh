#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/flow.exports
# Production configuration (flow.exports | storage-backup-dr/st163)
LEGACY_DRIFT_ST163 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st163)
EOF
