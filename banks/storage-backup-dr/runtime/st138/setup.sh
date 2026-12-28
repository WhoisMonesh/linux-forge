#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/bus.exports
# Production configuration (bus.exports | storage-backup-dr/st138)
LEGACY_DRIFT_ST138 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st138)
EOF
