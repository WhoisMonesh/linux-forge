#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/fed.conf
# Production configuration: fed.conf (samba-share-block-fed-smb | st221)
# Track: storage-backup-dr | Environment: production
[fed]
  old_backup_dataset
  read only = no
  valid users = @fed
# End of managed configuration (st221)
EOF
