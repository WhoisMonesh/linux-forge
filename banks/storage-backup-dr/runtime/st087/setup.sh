#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/crm.conf
# Production configuration: crm.conf (mdadm-raid-array-config-crm- | st087)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST087 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st087)
EOF
