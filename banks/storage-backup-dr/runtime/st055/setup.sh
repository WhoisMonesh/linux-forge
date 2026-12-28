#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/job.conf
# Production configuration: job.conf (zfs-dataset-policy-job-zfs | st055)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST055
compression=lz4
atime=off
quota=50G
# End of managed configuration (st055)
EOF
