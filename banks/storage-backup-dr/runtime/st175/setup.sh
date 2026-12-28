#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/idx.exports
# Production configuration (idx.exports | storage-backup-dr/st175)
LEGACY_DRIFT_ST175 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st175)
EOF
