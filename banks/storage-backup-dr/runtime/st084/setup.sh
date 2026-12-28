#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cli.conf
# Production configuration: cli.conf (mdadm-raid-array-config-cli- | st084)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST084 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st084)
EOF
