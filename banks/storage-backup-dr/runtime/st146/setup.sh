#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cli.exports
# Production configuration (cli.exports | storage-backup-dr/st146)
old_backup_dataset 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st146)
EOF
