#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/auth.conf
# Production configuration: auth.conf (samba-share-block-auth-smb | st193)
# Track: storage-backup-dr | Environment: production
[auth]
  LEGACY_DRIFT_ST193
  read only = no
  valid users = @auth
# End of managed configuration (st193)
EOF
