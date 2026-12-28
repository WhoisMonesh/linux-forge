#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-comet.conf
UUID=bad-comet /mnt/comet ext4 invalid_opt 0 0
EOF
