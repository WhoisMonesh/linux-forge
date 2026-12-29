#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/core.conf
# Production configuration: core.conf (samba-share-block-core-smb | st210)
# Track: storage-backup-dr | Environment: production
[core]
  old_backup_dataset
  read only = no
  valid users = @core
# End of managed configuration (st210)
EOF
