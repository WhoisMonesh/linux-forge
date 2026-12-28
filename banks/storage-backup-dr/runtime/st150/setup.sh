#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cron.exports
# Production configuration (cron.exports | storage-backup-dr/st150)
LEGACY_DRIFT_ST150 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st150)
EOF
