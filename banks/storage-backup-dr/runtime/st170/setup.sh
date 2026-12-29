#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/gw.exports
# Production configuration (gw.exports | storage-backup-dr/st170)
old_backup_dataset 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st170)
EOF
