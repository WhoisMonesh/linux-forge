#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/gw.conf
# Production configuration: gw.conf (mdadm-raid-array-config-gw-m | st108)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST108 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st108)
EOF
