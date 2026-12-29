#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/app.conf
# Production configuration: app.conf (samba-share-block-app-smb | st191)
# Track: storage-backup-dr | Environment: production
[app]
  old_backup_dataset
  read only = no
  valid users = @app
# End of managed configuration (st191)
EOF
