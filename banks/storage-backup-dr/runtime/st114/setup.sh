#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/img.conf
# Production configuration: img.conf (mdadm-raid-array-config-img- | st114)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST114 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st114)
EOF
