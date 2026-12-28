#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/hr.conf
# Production configuration: hr.conf (mdadm-raid-array-config-hr-m | st111)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST111 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st111)
EOF
