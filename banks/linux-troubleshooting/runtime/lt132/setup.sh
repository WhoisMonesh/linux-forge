#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-omega.conf
UUID=bad-omega /mnt/omega ext4 invalid_opt 0 0
EOF
