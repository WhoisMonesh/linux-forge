#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/crm.conf
# Production configuration: crm.conf (samba-share-block-crm-smb | st211)
# Track: storage-backup-dr | Environment: production
[crm]
  LEGACY_DRIFT_ST211
  read only = no
  valid users = @crm
# End of managed configuration (st211)
EOF
