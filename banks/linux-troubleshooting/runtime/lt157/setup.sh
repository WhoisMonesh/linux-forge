#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-harbor.conf
UUID=bad-harbor /mnt/harbor ext4 invalid_opt 0 0
EOF
