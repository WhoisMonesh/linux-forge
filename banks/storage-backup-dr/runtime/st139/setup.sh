#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cache.exports
# Production configuration (cache.exports | storage-backup-dr/st139)
LEGACY_DRIFT_ST139 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st139)
EOF
