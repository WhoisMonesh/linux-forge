#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-orbit.conf
UUID=bad-orbit /mnt/orbit ext4 invalid_opt 0 0
EOF
