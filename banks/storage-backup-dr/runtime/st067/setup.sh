#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/app.conf
# Production configuration: app.conf (mdadm-raid-array-config-app- | st067)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST067 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st067)
EOF
