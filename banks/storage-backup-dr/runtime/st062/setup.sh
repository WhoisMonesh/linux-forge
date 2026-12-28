#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/meta.conf
# Production configuration: meta.conf (zfs-dataset-policy-meta-zfs | st062)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST062
compression=lz4
atime=off
quota=50G
# End of managed configuration (st062)
EOF
