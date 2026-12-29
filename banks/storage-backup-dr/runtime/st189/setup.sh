#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/alert.conf
# Production configuration: alert.conf (samba-share-block-alert-smb | st189)
# Track: storage-backup-dr | Environment: production
[alert]
  old_backup_dataset
  read only = no
  valid users = @alert
# End of managed configuration (st189)
EOF
