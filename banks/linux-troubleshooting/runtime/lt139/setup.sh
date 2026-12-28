#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cache.conf
# Data mount for cache
UUID=bad-cache /mnt/cache ext4 invalid_opt 0 0
EOF
