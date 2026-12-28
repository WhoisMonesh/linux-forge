#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cron.conf
# Production configuration: cron.conf (mdadm-raid-array-config-cron | st088)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST088 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st088)
EOF
