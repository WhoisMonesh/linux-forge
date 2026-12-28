#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/fw.conf
# Production configuration: fw.conf (mdadm-raid-array-config-fw-m | st103)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST103 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st103)
EOF
