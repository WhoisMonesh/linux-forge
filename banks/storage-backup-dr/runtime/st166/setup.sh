#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/geo.exports
# Production configuration (geo.exports | storage-backup-dr/st166)
old_backup_dataset 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st166)
EOF
