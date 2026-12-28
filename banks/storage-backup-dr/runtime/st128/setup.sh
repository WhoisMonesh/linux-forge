#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/api.exports
# Production configuration (api.exports | storage-backup-dr/st128)
LEGACY_DRIFT_ST128 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st128)
EOF
