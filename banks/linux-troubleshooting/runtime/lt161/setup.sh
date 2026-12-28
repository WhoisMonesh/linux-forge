#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-jade.conf
UUID=bad-jade /mnt/jade ext4 invalid_opt 0 0
EOF
