#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/adm.conf
# Production configuration: adm.conf (samba-share-block-adm-smb | st188)
# Track: storage-backup-dr | Environment: production
[adm]
  LEGACY_DRIFT_ST188
  read only = no
  valid users = @adm
# End of managed configuration (st188)
EOF
