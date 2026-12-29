#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/iam.exports
# Production configuration (iam.exports | storage-backup-dr/st174)
old_backup_dataset 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st174)
EOF
