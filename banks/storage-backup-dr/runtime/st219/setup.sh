#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/evt.conf
# Production configuration: evt.conf (samba-share-block-evt-smb | st219)
# Track: storage-backup-dr | Environment: production
[evt]
  LEGACY_DRIFT_ST219
  read only = no
  valid users = @evt
# End of managed configuration (st219)
EOF
