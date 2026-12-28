#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-horizon.conf
UUID=bad-horizon /mnt/horizon ext4 invalid_opt 0 0
EOF
