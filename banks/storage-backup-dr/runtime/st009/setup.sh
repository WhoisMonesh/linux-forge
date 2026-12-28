#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/bak.conf
# Production configuration: bak.conf (zfs-dataset-policy-bak-zfs | st009)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST009
compression=lz4
atime=off
quota=50G
# End of managed configuration (st009)
EOF
