#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/calc.conf
# Production configuration: calc.conf (mdadm-raid-array-config-calc | st078)
# Track: storage-backup-dr | Environment: production
ARRAY old_backup_dataset metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st078)
EOF
