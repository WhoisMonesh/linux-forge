#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/log.exports
# Production configuration (log.exports | storage-backup-dr/st182)
LEGACY_DRIFT_ST182 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st182)
EOF
