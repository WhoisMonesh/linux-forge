#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/mail.conf
# Production configuration: mail.conf (zfs-dataset-policy-mail-zfs | st059)
# Track: storage-backup-dr | Environment: production
dataset=old_backup_dataset
compression=lz4
atime=off
quota=50G
# End of managed configuration (st059)
EOF
