#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-ci.conf
# Data mount for ci
UUID=bad-ci /mnt/ci ext4 invalid_opt 0 0
EOF
