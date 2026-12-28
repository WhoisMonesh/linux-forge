#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/fin.conf
# Production configuration: fin.conf (mdadm-raid-array-config-fin- | st099)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST099 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st099)
EOF
