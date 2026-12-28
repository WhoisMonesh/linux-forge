#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/db.conf
# Production configuration: db.conf (zfs-dataset-policy-db-zfs | st028)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST028
compression=lz4
atime=off
quota=50G
# End of managed configuration (st028)
EOF
