#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/flag.exports
# Production configuration (flag.exports | storage-backup-dr/st162)
LEGACY_DRIFT_ST162 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st162)
EOF
