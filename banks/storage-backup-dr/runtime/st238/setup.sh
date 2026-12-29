#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/img.conf
# Production configuration: img.conf (samba-share-block-img-smb | st238)
# Track: storage-backup-dr | Environment: production
[img]
  old_backup_dataset
  read only = no
  valid users = @img
# End of managed configuration (st238)
EOF
