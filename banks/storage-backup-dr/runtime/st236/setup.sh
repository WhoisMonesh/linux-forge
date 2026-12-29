#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/iam.conf
# Production configuration: iam.conf (samba-share-block-iam-smb | st236)
# Track: storage-backup-dr | Environment: production
[iam]
  old_backup_dataset
  read only = no
  valid users = @iam
# End of managed configuration (st236)
EOF
