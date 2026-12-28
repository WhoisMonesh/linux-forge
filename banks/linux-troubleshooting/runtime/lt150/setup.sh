#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-fiber.conf
UUID=bad-fiber /mnt/fiber ext4 invalid_opt 0 0
EOF
