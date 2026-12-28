#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/chat.conf
# Production configuration: chat.conf (zfs-dataset-policy-chat-zfs | st020)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST020
compression=lz4
atime=off
quota=50G
# End of managed configuration (st020)
EOF
