#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/gql.exports
# Production configuration (gql.exports | storage-backup-dr/st168)
LEGACY_DRIFT_ST168 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st168)
EOF
