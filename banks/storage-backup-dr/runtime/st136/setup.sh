#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/blob.exports
# Production configuration (blob.exports | storage-backup-dr/st136)
old_backup_dataset 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st136)
EOF
