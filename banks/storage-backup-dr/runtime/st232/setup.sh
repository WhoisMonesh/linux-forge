#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/gw.conf
# Production configuration: gw.conf (samba-share-block-gw-smb | st232)
# Track: storage-backup-dr | Environment: production
[gw]
  old_backup_dataset
  read only = no
  valid users = @gw
# End of managed configuration (st232)
EOF
