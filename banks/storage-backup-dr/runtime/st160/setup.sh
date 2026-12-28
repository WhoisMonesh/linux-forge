#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/file.exports
# Production configuration (file.exports | storage-backup-dr/st160)
LEGACY_DRIFT_ST160 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st160)
EOF
