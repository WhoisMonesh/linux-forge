#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/api.conf
# Production configuration: api.conf (mdadm-raid-array-config-api- | st066)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST066 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st066)
EOF
