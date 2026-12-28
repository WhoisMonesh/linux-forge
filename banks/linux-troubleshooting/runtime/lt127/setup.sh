#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-gamma.conf
UUID=bad-gamma /mnt/gamma ext4 invalid_opt 0 0
EOF
