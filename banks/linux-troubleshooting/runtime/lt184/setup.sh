#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-map.conf
# Data mount for map
UUID=bad-map /mnt/map ext4 invalid_opt 0 0
EOF
