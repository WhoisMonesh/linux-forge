#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-lantern.conf
UUID=bad-lantern /mnt/lantern ext4 invalid_opt 0 0
EOF
