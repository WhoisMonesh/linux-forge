#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/core.conf
# Production configuration: core.conf (mdadm-raid-array-config-core | st086)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST086 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st086)
EOF
