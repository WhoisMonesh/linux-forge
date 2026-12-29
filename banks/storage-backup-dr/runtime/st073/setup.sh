#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/bill.conf
# Production configuration: bill.conf (mdadm-raid-array-config-bill | st073)
# Track: storage-backup-dr | Environment: production
ARRAY old_backup_dataset metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st073)
EOF
