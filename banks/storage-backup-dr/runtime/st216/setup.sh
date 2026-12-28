#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/docs.conf
# Production configuration: docs.conf (samba-share-block-docs-smb | st216)
# Track: storage-backup-dr | Environment: production
[docs]
  LEGACY_DRIFT_ST216
  read only = no
  valid users = @docs
# End of managed configuration (st216)
EOF
