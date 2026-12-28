#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/inv.conf
# Production configuration: inv.conf (zfs-dataset-policy-inv-zfs | st054)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST054
compression=lz4
atime=off
quota=50G
# End of managed configuration (st054)
EOF
