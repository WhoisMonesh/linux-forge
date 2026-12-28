#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/auth.conf
# Production configuration: auth.conf (zfs-dataset-policy-auth-zfs | st007)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST007
compression=lz4
atime=off
quota=50G
# End of managed configuration (st007)
EOF
