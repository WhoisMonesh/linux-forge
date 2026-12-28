#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/edge.conf
# Production configuration: edge.conf (zfs-dataset-policy-edge-zfs | st031)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST031
compression=lz4
atime=off
quota=50G
# End of managed configuration (st031)
EOF
