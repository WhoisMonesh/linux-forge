#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/file.conf
# Production configuration: file.conf (samba-share-block-file-smb | st222)
# Track: storage-backup-dr | Environment: production
[file]
  LEGACY_DRIFT_ST222
  read only = no
  valid users = @file
# End of managed configuration (st222)
EOF
