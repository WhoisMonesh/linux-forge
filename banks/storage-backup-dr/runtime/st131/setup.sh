#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/auth.exports
# Production configuration (auth.exports | storage-backup-dr/st131)
LEGACY_DRIFT_ST131 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st131)
EOF
