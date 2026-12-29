#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/batch.conf
# Production configuration: batch.conf (samba-share-block-batch-smb | st196)
# Track: storage-backup-dr | Environment: production
[batch]
  old_backup_dataset
  read only = no
  valid users = @batch
# End of managed configuration (st196)
EOF
