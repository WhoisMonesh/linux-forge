#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/ing.conf
# Production configuration: ing.conf (mdadm-raid-array-config-ing- | st115)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST115 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st115)
EOF
