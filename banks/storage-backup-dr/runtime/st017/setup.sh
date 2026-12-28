#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/cart.conf
# Production configuration: cart.conf (zfs-dataset-policy-cart-zfs | st017)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST017
compression=lz4
atime=off
quota=50G
# End of managed configuration (st017)
EOF
