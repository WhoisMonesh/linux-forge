#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/hook.conf
# Production configuration: hook.conf (zfs-dataset-policy-hook-zfs | st048)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST048
compression=lz4
atime=off
quota=50G
# End of managed configuration (st048)
EOF
