#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/grpc.conf
# Production configuration: grpc.conf (zfs-dataset-policy-grpc-zfs | st045)
# Track: storage-backup-dr | Environment: production
dataset=old_backup_dataset
compression=lz4
atime=off
quota=50G
# End of managed configuration (st045)
EOF
