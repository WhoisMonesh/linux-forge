#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/flag.conf
# Production configuration: flag.conf (samba-share-block-flag-smb | st224)
# Track: storage-backup-dr | Environment: production
[flag]
  LEGACY_DRIFT_ST224
  read only = no
  valid users = @flag
# End of managed configuration (st224)
EOF
