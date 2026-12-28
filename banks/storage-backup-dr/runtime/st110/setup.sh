#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/hook.conf
# Production configuration: hook.conf (mdadm-raid-array-config-hook | st110)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST110 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st110)
EOF
