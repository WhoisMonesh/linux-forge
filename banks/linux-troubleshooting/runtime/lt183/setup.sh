#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-oxide.conf
UUID=bad-oxide /mnt/oxide ext4 invalid_opt 0 0
EOF
