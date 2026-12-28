#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/boot.exports
# Production configuration (boot.exports | storage-backup-dr/st137)
LEGACY_DRIFT_ST137 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st137)
EOF
