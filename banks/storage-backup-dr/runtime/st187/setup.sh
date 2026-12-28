#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/acct.conf
# Production configuration: acct.conf (samba-share-block-acct-smb | st187)
# Track: storage-backup-dr | Environment: production
[acct]
  LEGACY_DRIFT_ST187
  read only = no
  valid users = @acct
# End of managed configuration (st187)
EOF
