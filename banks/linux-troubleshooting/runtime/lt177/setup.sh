#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-node.conf
UUID=bad-node /mnt/node ext4 invalid_opt 0 0
EOF
