#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/gql.conf
# Production configuration: gql.conf (samba-share-block-gql-smb | st230)
# Track: storage-backup-dr | Environment: production
[gql]
  old_backup_dataset
  read only = no
  valid users = @gql
# End of managed configuration (st230)
EOF
