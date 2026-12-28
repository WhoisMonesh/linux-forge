#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/alert.conf
# Production configuration: alert.conf (zfs-dataset-policy-alert-zfs | st003)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST003
compression=lz4
atime=off
quota=50G
# End of managed configuration (st003)
EOF
