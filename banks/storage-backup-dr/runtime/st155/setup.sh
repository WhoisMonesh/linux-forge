#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/edge.exports
# Production configuration (edge.exports | storage-backup-dr/st155)
old_backup_dataset 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st155)
EOF
