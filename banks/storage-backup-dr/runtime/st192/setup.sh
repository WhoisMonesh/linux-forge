#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/arch.conf
# Production configuration: arch.conf (samba-share-block-arch-smb | st192)
# Track: storage-backup-dr | Environment: production
[arch]
  old_backup_dataset
  read only = no
  valid users = @arch
# End of managed configuration (st192)
EOF
