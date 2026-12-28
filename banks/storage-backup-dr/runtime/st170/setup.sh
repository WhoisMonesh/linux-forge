#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/gw.exports
# Production configuration (gw.exports | storage-backup-dr/st170)
LEGACY_DRIFT_ST170 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st170)
EOF
