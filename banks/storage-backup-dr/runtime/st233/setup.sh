#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/ha.conf
# Production configuration: ha.conf (samba-share-block-ha-smb | st233)
# Track: storage-backup-dr | Environment: production
[ha]
  old_backup_dataset
  read only = no
  valid users = @ha
# End of managed configuration (st233)
EOF
