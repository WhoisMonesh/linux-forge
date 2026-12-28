#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cdn.conf
# Production configuration: cdn.conf (zfs-dataset-policy-cdn-zfs | st018)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST018
compression=lz4
atime=off
quota=50G
# End of managed configuration (st018)
EOF
