#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/kiosk.conf
# Production configuration: kiosk.conf (samba-share-block-kiosk-smb | st243)
# Track: storage-backup-dr | Environment: production
[kiosk]
  old_backup_dataset
  read only = no
  valid users = @kiosk
# End of managed configuration (st243)
EOF
