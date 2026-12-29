#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/data.conf
# Production configuration: data.conf (samba-share-block-data-smb | st213)
# Track: storage-backup-dr | Environment: production
[data]
  old_backup_dataset
  read only = no
  valid users = @data
# End of managed configuration (st213)
EOF
