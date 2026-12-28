#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/git.conf
# Production configuration: git.conf (zfs-dataset-policy-git-zfs | st043)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST043
compression=lz4
atime=off
quota=50G
# End of managed configuration (st043)
EOF
