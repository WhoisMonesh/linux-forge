#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/chat.conf
# Production configuration: chat.conf (mdadm-raid-array-config-chat | st082)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST082 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st082)
EOF
