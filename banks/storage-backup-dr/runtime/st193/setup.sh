#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/auth.conf
# Production configuration: auth.conf (samba-share-block-auth-smb | st193)
# Track: storage-backup-dr | Environment: production
[auth]
  old_backup_dataset
  read only = no
  valid users = @auth
# End of managed configuration (st193)
EOF
