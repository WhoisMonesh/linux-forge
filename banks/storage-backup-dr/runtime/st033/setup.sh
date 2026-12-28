#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/evt.conf
# Production configuration: evt.conf (zfs-dataset-policy-evt-zfs | st033)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST033
compression=lz4
atime=off
quota=50G
# End of managed configuration (st033)
EOF
