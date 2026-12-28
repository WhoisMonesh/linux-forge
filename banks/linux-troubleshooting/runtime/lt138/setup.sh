#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-bus.conf
# Data mount for bus
UUID=bad-bus /mnt/bus ext4 invalid_opt 0 0
EOF
