#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/acct.conf
# Production configuration: acct.conf (zfs-dataset-policy-acct-zfs | st001)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST001
compression=lz4
atime=off
quota=50G
# End of managed configuration (st001)
EOF
