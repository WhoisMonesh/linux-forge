#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cdn.conf
# Data mount for cdn
UUID=bad-cdn /mnt/cdn ext4 invalid_opt 0 0
EOF
