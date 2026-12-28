#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/alert.conf
# Production configuration: alert.conf (mdadm-raid-array-config-aler | st065)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST065 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st065)
EOF
