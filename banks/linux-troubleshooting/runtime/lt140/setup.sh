#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-calc.conf
# Data mount for calc
UUID=bad-calc /mnt/calc ext4 invalid_opt 0 0
EOF
