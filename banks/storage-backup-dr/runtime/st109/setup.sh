#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/ha.conf
# Production configuration: ha.conf (mdadm-raid-array-config-ha-m | st109)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST109 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st109)
EOF
