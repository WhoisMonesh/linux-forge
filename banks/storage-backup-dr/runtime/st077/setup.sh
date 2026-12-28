#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cache.conf
# Production configuration: cache.conf (mdadm-raid-array-config-cach | st077)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST077 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st077)
EOF
