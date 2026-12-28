#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cms.conf
# Production configuration: cms.conf (zfs-dataset-policy-cms-zfs | st023)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST023
compression=lz4
atime=off
quota=50G
# End of managed configuration (st023)
EOF
