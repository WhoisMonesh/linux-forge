#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/bus.conf
# Production configuration: bus.conf (samba-share-block-bus-smb | st200)
# Track: storage-backup-dr | Environment: production
[bus]
  old_backup_dataset
  read only = no
  valid users = @bus
# End of managed configuration (st200)
EOF
