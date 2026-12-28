#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-pilot.conf
UUID=bad-pilot /mnt/pilot ext4 invalid_opt 0 0
EOF
