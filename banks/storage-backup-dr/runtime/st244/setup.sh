#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/log.conf
# Production configuration: log.conf (samba-share-block-log-smb | st244)
# Track: storage-backup-dr | Environment: production
[log]
  old_backup_dataset
  read only = no
  valid users = @log
# End of managed configuration (st244)
EOF
