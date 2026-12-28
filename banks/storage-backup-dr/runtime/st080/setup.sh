#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cdn.conf
# Production configuration: cdn.conf (mdadm-raid-array-config-cdn- | st080)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST080 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st080)
EOF
