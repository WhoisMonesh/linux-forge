#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-atlas.conf
UUID=bad-atlas /mnt/atlas ext4 invalid_opt 0 0
EOF
