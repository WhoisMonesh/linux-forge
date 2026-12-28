#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/hook.conf
# Production configuration: hook.conf (samba-share-block-hook-smb | st234)
# Track: storage-backup-dr | Environment: production
[hook]
  LEGACY_DRIFT_ST234
  read only = no
  valid users = @hook
# End of managed configuration (st234)
EOF
