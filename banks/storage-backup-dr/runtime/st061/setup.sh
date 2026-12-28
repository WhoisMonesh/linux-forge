#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/mesh.conf
# Production configuration: mesh.conf (zfs-dataset-policy-mesh-zfs | st061)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST061
compression=lz4
atime=off
quota=50G
# End of managed configuration (st061)
EOF
