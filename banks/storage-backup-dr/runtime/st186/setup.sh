#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/meta.exports
# Production configuration (meta.exports | storage-backup-dr/st186)
LEGACY_DRIFT_ST186 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st186)
EOF
