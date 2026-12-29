#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cdn.conf
# Production configuration: cdn.conf (samba-share-block-cdn-smb | st204)
# Track: storage-backup-dr | Environment: production
[cdn]
  old_backup_dataset
  read only = no
  valid users = @cdn
# End of managed configuration (st204)
EOF
