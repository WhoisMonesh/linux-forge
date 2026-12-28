#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/boot.conf
# Production configuration: boot.conf (samba-share-block-boot-smb | st199)
# Track: storage-backup-dr | Environment: production
[boot]
  LEGACY_DRIFT_ST199
  read only = no
  valid users = @boot
# End of managed configuration (st199)
EOF
