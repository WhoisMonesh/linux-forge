#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-oasis.conf
UUID=bad-oasis /mnt/oasis ext4 invalid_opt 0 0
EOF
