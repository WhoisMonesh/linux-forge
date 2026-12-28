#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/arch.conf
# Production configuration: arch.conf (zfs-dataset-policy-arch-zfs | st006)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST006
compression=lz4
atime=off
quota=50G
# End of managed configuration (st006)
EOF
