#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/kiosk.conf
# Production configuration: kiosk.conf (mdadm-raid-array-config-kios | st119)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST119 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st119)
EOF
