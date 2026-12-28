#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/meta.conf
# Production configuration: meta.conf (samba-share-block-meta-smb | st248)
# Track: storage-backup-dr | Environment: production
[meta]
  LEGACY_DRIFT_ST248
  read only = no
  valid users = @meta
# End of managed configuration (st248)
EOF
