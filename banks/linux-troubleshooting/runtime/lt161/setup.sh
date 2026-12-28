#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-fin.conf
# Data mount for fin
UUID=bad-fin /mnt/fin ext4 invalid_opt 0 0
EOF
