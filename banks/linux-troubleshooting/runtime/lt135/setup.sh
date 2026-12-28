#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-beacon.conf
UUID=bad-beacon /mnt/beacon ext4 invalid_opt 0 0
EOF
