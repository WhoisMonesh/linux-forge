#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/etl.exports
# Production configuration (etl.exports | storage-backup-dr/st156)
LEGACY_DRIFT_ST156 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st156)
EOF
