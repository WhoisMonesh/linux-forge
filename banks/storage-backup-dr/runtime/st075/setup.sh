#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/boot.conf
# Production configuration: boot.conf (mdadm-raid-array-config-boot | st075)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST075 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st075)
EOF
