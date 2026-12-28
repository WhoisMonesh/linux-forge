#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/ing.conf
# Production configuration: ing.conf (samba-share-block-ing-smb | st239)
# Track: storage-backup-dr | Environment: production
[ing]
  LEGACY_DRIFT_ST239
  read only = no
  valid users = @ing
# End of managed configuration (st239)
EOF
