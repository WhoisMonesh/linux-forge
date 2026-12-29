#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/db.conf
# Production configuration: db.conf (samba-share-block-db-smb | st214)
# Track: storage-backup-dr | Environment: production
[db]
  old_backup_dataset
  read only = no
  valid users = @db
# End of managed configuration (st214)
EOF
