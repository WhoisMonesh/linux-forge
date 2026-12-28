#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/kiosk.conf
# Production configuration: kiosk.conf (zfs-dataset-policy-kiosk-zfs | st057)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST057
compression=lz4
atime=off
quota=50G
# End of managed configuration (st057)
EOF
