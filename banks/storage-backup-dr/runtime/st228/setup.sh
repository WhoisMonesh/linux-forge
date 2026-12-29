#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/geo.conf
# Production configuration: geo.conf (samba-share-block-geo-smb | st228)
# Track: storage-backup-dr | Environment: production
[geo]
  old_backup_dataset
  read only = no
  valid users = @geo
# End of managed configuration (st228)
EOF
