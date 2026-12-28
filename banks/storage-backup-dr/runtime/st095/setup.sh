#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/evt.conf
# Production configuration: evt.conf (mdadm-raid-array-config-evt- | st095)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST095 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st095)
EOF
