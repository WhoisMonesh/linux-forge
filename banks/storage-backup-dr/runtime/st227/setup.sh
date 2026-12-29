#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/fw.conf
# Production configuration: fw.conf (samba-share-block-fw-smb | st227)
# Track: storage-backup-dr | Environment: production
[fw]
  old_backup_dataset
  read only = no
  valid users = @fw
# End of managed configuration (st227)
EOF
