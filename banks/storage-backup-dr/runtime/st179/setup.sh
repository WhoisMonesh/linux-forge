#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/job.exports
# Production configuration (job.exports | storage-backup-dr/st179)
LEGACY_DRIFT_ST179 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st179)
EOF
