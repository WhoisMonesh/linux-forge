#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cache.conf
# Production configuration: cache.conf (samba-share-block-cache-smb | st201)
# Track: storage-backup-dr | Environment: production
[cache]
  LEGACY_DRIFT_ST201
  read only = no
  valid users = @cache
# End of managed configuration (st201)
EOF
