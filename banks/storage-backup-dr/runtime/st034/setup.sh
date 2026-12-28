#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/exp.conf
# Production configuration: exp.conf (zfs-dataset-policy-exp-zfs | st034)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST034
compression=lz4
atime=off
quota=50G
# End of managed configuration (st034)
EOF
