#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/adm.conf
# Production configuration: adm.conf (zfs-dataset-policy-adm-zfs | st002)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST002
compression=lz4
atime=off
quota=50G
# End of managed configuration (st002)
EOF
