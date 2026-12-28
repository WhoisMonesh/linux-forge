#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-bill.conf
# Data mount for bill
UUID=bad-bill /mnt/bill ext4 invalid_opt 0 0
EOF
