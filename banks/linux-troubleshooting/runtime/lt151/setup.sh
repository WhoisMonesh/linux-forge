#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-data.conf
# Data mount for data
UUID=bad-data /mnt/data ext4 invalid_opt 0 0
EOF
