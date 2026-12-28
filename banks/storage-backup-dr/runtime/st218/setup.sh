#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/etl.conf
# Production configuration: etl.conf (samba-share-block-etl-smb | st218)
# Track: storage-backup-dr | Environment: production
[etl]
  LEGACY_DRIFT_ST218
  read only = no
  valid users = @etl
# End of managed configuration (st218)
EOF
