#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/api.conf
# Production configuration: api.conf (samba-share-block-api-smb | st190)
# Track: storage-backup-dr | Environment: production
[api]
  LEGACY_DRIFT_ST190
  read only = no
  valid users = @api
# End of managed configuration (st190)
EOF
