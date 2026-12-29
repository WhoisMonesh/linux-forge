#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/key.conf
# Production configuration: key.conf (samba-share-block-key-smb | st242)
# Track: storage-backup-dr | Environment: production
[key]
  old_backup_dataset
  read only = no
  valid users = @key
# End of managed configuration (st242)
EOF
