#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-origin.conf
UUID=bad-origin /mnt/origin ext4 invalid_opt 0 0
EOF
