#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/inv.conf
# Production configuration: inv.conf (samba-share-block-inv-smb | st240)
# Track: storage-backup-dr | Environment: production
[inv]
  LEGACY_DRIFT_ST240
  read only = no
  valid users = @inv
# End of managed configuration (st240)
EOF
