#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/log.conf
# Production configuration: log.conf (mdadm-raid-array-config-log- | st120)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST120 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st120)
EOF
