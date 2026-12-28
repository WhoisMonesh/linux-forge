#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/fin.conf
# Production configuration: fin.conf (samba-share-block-fin-smb | st223)
# Track: storage-backup-dr | Environment: production
[fin]
  LEGACY_DRIFT_ST223
  read only = no
  valid users = @fin
# End of managed configuration (st223)
EOF
