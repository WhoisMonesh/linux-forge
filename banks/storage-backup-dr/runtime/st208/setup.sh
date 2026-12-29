#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cli.conf
# Production configuration: cli.conf (samba-share-block-cli-smb | st208)
# Track: storage-backup-dr | Environment: production
[cli]
  old_backup_dataset
  read only = no
  valid users = @cli
# End of managed configuration (st208)
EOF
