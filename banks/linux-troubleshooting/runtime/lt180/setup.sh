#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-key.conf
# Data mount for key
UUID=bad-key /mnt/key ext4 invalid_opt 0 0
EOF
