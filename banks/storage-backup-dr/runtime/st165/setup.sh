#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/fw.exports
# Production configuration (fw.exports | storage-backup-dr/st165)
LEGACY_DRIFT_ST165 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st165)
EOF
