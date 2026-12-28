#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/auto.conf
# Production configuration: auto.conf (samba-share-block-auto-smb | st194)
# Track: storage-backup-dr | Environment: production
[auto]
  LEGACY_DRIFT_ST194
  read only = no
  valid users = @auto
# End of managed configuration (st194)
EOF
