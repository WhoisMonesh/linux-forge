#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/ci.conf
# Production configuration: ci.conf (zfs-dataset-policy-ci-zfs | st021)
# Track: storage-backup-dr | Environment: production
dataset=old_backup_dataset
compression=lz4
atime=off
quota=50G
# End of managed configuration (st021)
EOF
