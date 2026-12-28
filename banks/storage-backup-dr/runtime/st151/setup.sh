#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/data.exports
# Production configuration (data.exports | storage-backup-dr/st151)
LEGACY_DRIFT_ST151 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st151)
EOF
