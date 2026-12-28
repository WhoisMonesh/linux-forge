#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/kiosk.conf
# Production configuration: kiosk.conf (samba-share-block-kiosk-smb | st243)
# Track: storage-backup-dr | Environment: production
[kiosk]
  LEGACY_DRIFT_ST243
  read only = no
  valid users = @kiosk
# End of managed configuration (st243)
EOF
