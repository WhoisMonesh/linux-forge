#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/grpc.conf
# Production configuration: grpc.conf (samba-share-block-grpc-smb | st231)
# Track: storage-backup-dr | Environment: production
[grpc]
  LEGACY_DRIFT_ST231
  read only = no
  valid users = @grpc
# End of managed configuration (st231)
EOF
