#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-theta.conf
UUID=bad-theta /mnt/theta ext4 invalid_opt 0 0
EOF
