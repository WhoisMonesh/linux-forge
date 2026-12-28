#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-alpha.conf
UUID=bad-alpha /mnt/alpha ext4 invalid_opt 0 0
EOF
