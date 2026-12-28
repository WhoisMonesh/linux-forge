#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/bak.exports
# Production configuration (bak.exports | storage-backup-dr/st133)
LEGACY_DRIFT_ST133 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st133)
EOF
