#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/inv.conf
# Production configuration: inv.conf (mdadm-raid-array-config-inv- | st116)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST116 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st116)
EOF
