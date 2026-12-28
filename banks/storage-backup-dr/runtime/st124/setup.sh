#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/meta.conf
# Production configuration: meta.conf (mdadm-raid-array-config-meta | st124)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST124 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st124)
EOF
