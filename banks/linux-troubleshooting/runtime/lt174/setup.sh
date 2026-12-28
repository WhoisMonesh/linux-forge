#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-meteor.conf
UUID=bad-meteor /mnt/meteor ext4 invalid_opt 0 0
EOF
