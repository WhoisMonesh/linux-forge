#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cron.conf
# Production configuration: cron.conf (samba-share-block-cron-smb | st212)
# Track: storage-backup-dr | Environment: production
[cron]
  old_backup_dataset
  read only = no
  valid users = @cron
# End of managed configuration (st212)
EOF
