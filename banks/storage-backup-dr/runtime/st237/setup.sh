#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/idx.conf
# Production configuration: idx.conf (samba-share-block-idx-smb | st237)
# Track: storage-backup-dr | Environment: production
[idx]
  old_backup_dataset
  read only = no
  valid users = @idx
# End of managed configuration (st237)
EOF
