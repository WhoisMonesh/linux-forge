#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/flow.conf
# Production configuration: flow.conf (samba-share-block-flow-smb | st225)
# Track: storage-backup-dr | Environment: production
[flow]
  LEGACY_DRIFT_ST225
  read only = no
  valid users = @flow
# End of managed configuration (st225)
EOF
