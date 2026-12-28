#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/flow.conf
# Production configuration: flow.conf (mdadm-raid-array-config-flow | st101)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST101 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st101)
EOF
