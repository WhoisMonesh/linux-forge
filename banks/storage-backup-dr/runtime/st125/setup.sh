#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/acct.exports
# Production configuration (acct.exports | storage-backup-dr/st125)
old_backup_dataset 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st125)
EOF
