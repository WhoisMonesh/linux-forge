#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/map.conf
# Production configuration: map.conf (zfs-dataset-policy-map-zfs | st060)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST060
compression=lz4
atime=off
quota=50G
# End of managed configuration (st060)
EOF
