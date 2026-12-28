#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-fusion.conf
UUID=bad-fusion /mnt/fusion ext4 invalid_opt 0 0
EOF
