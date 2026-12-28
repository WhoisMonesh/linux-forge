#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/api.conf
# Production configuration: api.conf (zfs-dataset-policy-api-zfs | st004)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST004
compression=lz4
atime=off
quota=50G
# End of managed configuration (st004)
EOF
