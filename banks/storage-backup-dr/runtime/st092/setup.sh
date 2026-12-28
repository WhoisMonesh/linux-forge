#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/docs.conf
# Production configuration: docs.conf (mdadm-raid-array-config-docs | st092)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST092 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st092)
EOF
