#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-meadow.conf
UUID=bad-meadow /mnt/meadow ext4 invalid_opt 0 0
EOF
