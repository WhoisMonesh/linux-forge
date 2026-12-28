#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/app.exports
# Production configuration (app.exports | storage-backup-dr/st129)
LEGACY_DRIFT_ST129 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st129)
EOF
