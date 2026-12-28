#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/grpc.conf
# Production configuration: grpc.conf (mdadm-raid-array-config-grpc | st107)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST107 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st107)
EOF
