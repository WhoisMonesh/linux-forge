#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/geo.conf
# Production configuration: geo.conf (zfs-dataset-policy-geo-zfs | st042)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST042
compression=lz4
atime=off
quota=50G
# End of managed configuration (st042)
EOF
