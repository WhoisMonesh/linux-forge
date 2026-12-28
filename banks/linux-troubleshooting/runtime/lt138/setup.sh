#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cedar.conf
UUID=bad-cedar /mnt/cedar ext4 invalid_opt 0 0
EOF
