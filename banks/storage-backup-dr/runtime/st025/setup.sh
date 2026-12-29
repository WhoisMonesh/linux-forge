#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/crm.conf
# Production configuration: crm.conf (zfs-dataset-policy-crm-zfs | st025)
# Track: storage-backup-dr | Environment: production
dataset=old_backup_dataset
compression=lz4
atime=off
quota=50G
# End of managed configuration (st025)
EOF
