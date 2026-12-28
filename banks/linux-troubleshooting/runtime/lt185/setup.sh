#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-phoenix.conf
UUID=bad-phoenix /mnt/phoenix ext4 invalid_opt 0 0
EOF
