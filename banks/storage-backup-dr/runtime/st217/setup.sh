#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/edge.conf
# Production configuration: edge.conf (samba-share-block-edge-smb | st217)
# Track: storage-backup-dr | Environment: production
[edge]
  LEGACY_DRIFT_ST217
  read only = no
  valid users = @edge
# End of managed configuration (st217)
EOF
