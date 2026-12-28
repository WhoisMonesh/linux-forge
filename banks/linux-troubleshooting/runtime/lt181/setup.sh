#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-kiosk.conf
# Data mount for kiosk
UUID=bad-kiosk /mnt/kiosk ext4 invalid_opt 0 0
EOF
