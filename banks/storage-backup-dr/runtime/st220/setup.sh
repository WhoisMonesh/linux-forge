#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/exp.conf
# Production configuration: exp.conf (samba-share-block-exp-smb | st220)
# Track: storage-backup-dr | Environment: production
[exp]
  old_backup_dataset
  read only = no
  valid users = @exp
# End of managed configuration (st220)
EOF
