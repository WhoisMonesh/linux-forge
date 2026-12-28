#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-kernel.conf
UUID=bad-kernel /mnt/kernel ext4 invalid_opt 0 0
EOF
