#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-lunar.conf
UUID=bad-lunar /mnt/lunar ext4 invalid_opt 0 0
EOF
