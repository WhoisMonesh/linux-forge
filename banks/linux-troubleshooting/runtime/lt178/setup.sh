#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-nova.conf
UUID=bad-nova /mnt/nova ext4 invalid_opt 0 0
EOF
