#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/blob.conf
# Production configuration: blob.conf (samba-share-block-blob-smb | st198)
# Track: storage-backup-dr | Environment: production
[blob]
  LEGACY_DRIFT_ST198
  read only = no
  valid users = @blob
# End of managed configuration (st198)
EOF
