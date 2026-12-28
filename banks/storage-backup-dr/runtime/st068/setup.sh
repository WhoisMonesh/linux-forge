#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/arch.conf
# Production configuration: arch.conf (mdadm-raid-array-config-arch | st068)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST068 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st068)
EOF
