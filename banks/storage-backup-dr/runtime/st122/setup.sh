#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/map.conf
# Production configuration: map.conf (mdadm-raid-array-config-map- | st122)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST122 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st122)
EOF
