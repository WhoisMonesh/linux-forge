#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-edge.conf
# Data mount for edge
UUID=bad-edge /mnt/edge ext4 invalid_opt 0 0
EOF
