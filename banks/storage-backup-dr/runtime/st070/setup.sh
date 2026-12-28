#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/auto.conf
# Production configuration: auto.conf (mdadm-raid-array-config-auto | st070)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST070 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st070)
EOF
