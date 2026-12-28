#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cache.conf
# Production configuration: cache.conf (zfs-dataset-policy-cache-zfs | st015)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST015
compression=lz4
atime=off
quota=50G
# End of managed configuration (st015)
EOF
