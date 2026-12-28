#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-ha.conf
# Data mount for ha
UUID=bad-ha /mnt/ha ext4 invalid_opt 0 0
EOF
