#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/ci.conf
# Production configuration: ci.conf (samba-share-block-ci-smb | st207)
# Track: storage-backup-dr | Environment: production
[ci]
  LEGACY_DRIFT_ST207
  read only = no
  valid users = @ci
# End of managed configuration (st207)
EOF
