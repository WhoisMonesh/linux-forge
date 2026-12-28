#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/ing.conf
# Production configuration: ing.conf (zfs-dataset-policy-ing-zfs | st053)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST053
compression=lz4
atime=off
quota=50G
# End of managed configuration (st053)
EOF
