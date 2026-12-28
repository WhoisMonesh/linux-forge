#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-edge.conf
UUID=bad-edge /mnt/edge ext4 invalid_opt 0 0
EOF
