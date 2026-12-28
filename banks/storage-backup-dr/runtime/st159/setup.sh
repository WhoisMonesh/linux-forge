#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/fed.exports
# Production configuration (fed.exports | storage-backup-dr/st159)
LEGACY_DRIFT_ST159 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st159)
EOF
