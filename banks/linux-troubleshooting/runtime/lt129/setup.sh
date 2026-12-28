#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-epsilon.conf
UUID=bad-epsilon /mnt/epsilon ext4 invalid_opt 0 0
EOF
