#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-frost.conf
UUID=bad-frost /mnt/frost ext4 invalid_opt 0 0
EOF
