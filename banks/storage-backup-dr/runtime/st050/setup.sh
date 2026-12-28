#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/iam.conf
# Production configuration: iam.conf (zfs-dataset-policy-iam-zfs | st050)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST050
compression=lz4
atime=off
quota=50G
# End of managed configuration (st050)
EOF
