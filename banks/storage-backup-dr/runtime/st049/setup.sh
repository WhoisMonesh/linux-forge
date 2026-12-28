#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/hr.conf
# Production configuration: hr.conf (zfs-dataset-policy-hr-zfs | st049)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST049
compression=lz4
atime=off
quota=50G
# End of managed configuration (st049)
EOF
