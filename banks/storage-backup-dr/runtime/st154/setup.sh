#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/docs.exports
# Production configuration (docs.exports | storage-backup-dr/st154)
LEGACY_DRIFT_ST154 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st154)
EOF
