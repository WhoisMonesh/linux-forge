#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-lens.conf
UUID=bad-lens /mnt/lens ext4 invalid_opt 0 0
EOF
