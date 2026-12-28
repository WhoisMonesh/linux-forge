#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/exp.exports
# Production configuration (exp.exports | storage-backup-dr/st158)
LEGACY_DRIFT_ST158 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st158)
EOF
