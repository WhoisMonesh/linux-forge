#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/fw.conf
# Production configuration: fw.conf (zfs-dataset-policy-fw-zfs | st041)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST041
compression=lz4
atime=off
quota=50G
# End of managed configuration (st041)
EOF
