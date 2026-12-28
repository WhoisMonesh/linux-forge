#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/gw.conf
# Production configuration: gw.conf (zfs-dataset-policy-gw-zfs | st046)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST046
compression=lz4
atime=off
quota=50G
# End of managed configuration (st046)
EOF
