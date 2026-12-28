#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/data.conf
# Production configuration: data.conf (zfs-dataset-policy-data-zfs | st027)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST027
compression=lz4
atime=off
quota=50G
# End of managed configuration (st027)
EOF
