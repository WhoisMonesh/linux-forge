#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/core.exports
# Production configuration (core.exports | storage-backup-dr/st148)
LEGACY_DRIFT_ST148 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st148)
EOF
