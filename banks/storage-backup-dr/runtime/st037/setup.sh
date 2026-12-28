#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/fin.conf
# Production configuration: fin.conf (zfs-dataset-policy-fin-zfs | st037)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST037
compression=lz4
atime=off
quota=50G
# End of managed configuration (st037)
EOF
