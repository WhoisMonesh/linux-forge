#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/calc.conf
# Production configuration: calc.conf (samba-share-block-calc-smb | st202)
# Track: storage-backup-dr | Environment: production
[calc]
  old_backup_dataset
  read only = no
  valid users = @calc
# End of managed configuration (st202)
EOF
