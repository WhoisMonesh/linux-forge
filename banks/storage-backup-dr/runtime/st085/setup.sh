#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cms.conf
# Production configuration: cms.conf (mdadm-raid-array-config-cms- | st085)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST085 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st085)
EOF
