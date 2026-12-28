#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/etl.conf
# Production configuration: etl.conf (mdadm-raid-array-config-etl- | st094)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST094 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st094)
EOF
