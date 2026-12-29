#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/grpc.exports
# Production configuration (grpc.exports | storage-backup-dr/st169)
old_backup_dataset 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st169)
EOF
