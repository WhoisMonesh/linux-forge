#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/job.conf
# Production configuration: job.conf (mdadm-raid-array-config-job- | st117)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST117 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st117)
EOF
