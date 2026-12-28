#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/file.conf
# Production configuration: file.conf (mdadm-raid-array-config-file | st098)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST098 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st098)
EOF
