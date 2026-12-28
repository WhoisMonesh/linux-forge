#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/bak.conf
# Production configuration: bak.conf (samba-share-block-bak-smb | st195)
# Track: storage-backup-dr | Environment: production
[bak]
  LEGACY_DRIFT_ST195
  read only = no
  valid users = @bak
# End of managed configuration (st195)
EOF
