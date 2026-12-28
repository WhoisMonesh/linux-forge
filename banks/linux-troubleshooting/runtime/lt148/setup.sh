#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-core.conf
# Data mount for core
UUID=bad-core /mnt/core ext4 invalid_opt 0 0
EOF
