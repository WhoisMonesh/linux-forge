#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/bill.conf
# Production configuration: bill.conf (samba-share-block-bill-smb | st197)
# Track: storage-backup-dr | Environment: production
[bill]
  LEGACY_DRIFT_ST197
  read only = no
  valid users = @bill
# End of managed configuration (st197)
EOF
