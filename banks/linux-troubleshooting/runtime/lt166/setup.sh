#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-geo.conf
# Data mount for geo
UUID=bad-geo /mnt/geo ext4 invalid_opt 0 0
EOF
