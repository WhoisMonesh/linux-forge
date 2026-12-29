#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/git.conf
# Production configuration: git.conf (samba-share-block-git-smb | st229)
# Track: storage-backup-dr | Environment: production
[git]
  old_backup_dataset
  read only = no
  valid users = @git
# End of managed configuration (st229)
EOF
