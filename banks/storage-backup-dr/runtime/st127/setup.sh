#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/alert.exports
# Production configuration (alert.exports | storage-backup-dr/st127)
LEGACY_DRIFT_ST127 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st127)
EOF
