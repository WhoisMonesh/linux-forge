#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/boot.conf
# Production configuration: boot.conf (zfs-dataset-policy-boot-zfs | st013)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST013
compression=lz4
atime=off
quota=50G
# End of managed configuration (st013)
EOF
