#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/form.conf
# Production configuration: form.conf (mdadm-raid-array-config-form | st102)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST102 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st102)
EOF
