#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-boot.conf
# Data mount for boot
UUID=bad-boot /mnt/boot ext4 invalid_opt 0 0
EOF
