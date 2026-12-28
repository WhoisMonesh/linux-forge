#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-auto.conf
# Data mount for auto
UUID=bad-auto /mnt/auto ext4 invalid_opt 0 0
EOF
