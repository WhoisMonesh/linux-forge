#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cart.conf
# Data mount for cart
UUID=bad-cart /mnt/cart ext4 invalid_opt 0 0
EOF
