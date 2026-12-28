#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/ha.conf
# Production configuration: ha.conf (zfs-dataset-policy-ha-zfs | st047)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST047
compression=lz4
atime=off
quota=50G
# End of managed configuration (st047)
EOF
