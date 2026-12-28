#!/usr/bin/env bash
mkdir -p /etc/mdadm/conf.d
cat <<'EOF' > /etc/mdadm/conf.d/cart.conf
# Production configuration: cart.conf (mdadm-raid-array-config-cart | st079)
# Track: storage-backup-dr | Environment: production
ARRAY LEGACY_DRIFT_ST079 metadata=1.2 level=raid1 num-devices=2
# End of managed configuration (st079)
EOF
