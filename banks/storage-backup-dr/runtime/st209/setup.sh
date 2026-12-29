#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cms.conf
# Production configuration: cms.conf (samba-share-block-cms-smb | st209)
# Track: storage-backup-dr | Environment: production
[cms]
  old_backup_dataset
  read only = no
  valid users = @cms
# End of managed configuration (st209)
EOF
