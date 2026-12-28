#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/hr.conf
# Production configuration: hr.conf (samba-share-block-hr-smb | st235)
# Track: storage-backup-dr | Environment: production
[hr]
  LEGACY_DRIFT_ST235
  read only = no
  valid users = @hr
# End of managed configuration (st235)
EOF
