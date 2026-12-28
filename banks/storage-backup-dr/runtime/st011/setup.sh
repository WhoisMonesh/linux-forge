#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/bill.conf
# Production configuration: bill.conf (zfs-dataset-policy-bill-zfs | st011)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST011
compression=lz4
atime=off
quota=50G
# End of managed configuration (st011)
EOF
