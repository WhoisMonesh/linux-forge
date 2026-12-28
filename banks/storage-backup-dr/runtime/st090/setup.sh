#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/db.conf
# Production configuration: db.conf (mdadm-raid-array-config-db-m | st090)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST090 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st090)
EOF
