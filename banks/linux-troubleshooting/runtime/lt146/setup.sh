#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-echo.conf
UUID=bad-echo /mnt/echo ext4 invalid_opt 0 0
EOF
