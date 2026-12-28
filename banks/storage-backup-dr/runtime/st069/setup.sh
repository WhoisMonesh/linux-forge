#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/auth.conf
# Production configuration: auth.conf (mdadm-raid-array-config-auth | st069)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST069 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st069)
EOF
