#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-ing.conf
# Data mount for ing
UUID=bad-ing /mnt/ing ext4 invalid_opt 0 0
EOF
