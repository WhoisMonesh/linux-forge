#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-arch.conf
# Data mount for arch
UUID=bad-arch /mnt/arch ext4 invalid_opt 0 0
EOF
