#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-kite.conf
UUID=bad-kite /mnt/kite ext4 invalid_opt 0 0
EOF
