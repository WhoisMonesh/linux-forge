#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cert.conf
# Production configuration: cert.conf (mdadm-raid-array-config-cert | st081)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST081 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st081)
EOF
