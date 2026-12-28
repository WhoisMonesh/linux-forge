#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/mesh.conf
# Production configuration: mesh.conf (mdadm-raid-array-config-mesh | st123)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST123 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st123)
EOF
