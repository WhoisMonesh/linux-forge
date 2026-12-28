#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/calc.conf
# Production configuration: calc.conf (zfs-dataset-policy-calc-zfs | st016)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST016
compression=lz4
atime=off
quota=50G
# End of managed configuration (st016)
EOF
