#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/map.conf
# Production configuration: map.conf (samba-share-block-map-smb | st246)
# Track: storage-backup-dr | Environment: production
[map]
  LEGACY_DRIFT_ST246
  read only = no
  valid users = @map
# End of managed configuration (st246)
EOF
