#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-gw.conf
# Data mount for gw
UUID=bad-gw /mnt/gw ext4 invalid_opt 0 0
EOF
