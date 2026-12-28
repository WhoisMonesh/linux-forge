#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/data.conf
# Production configuration: data.conf (mdadm-raid-array-config-data | st089)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST089 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st089)
EOF
