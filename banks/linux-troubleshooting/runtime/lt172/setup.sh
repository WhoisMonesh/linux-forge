#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-mercury.conf
UUID=bad-mercury /mnt/mercury ext4 invalid_opt 0 0
EOF
