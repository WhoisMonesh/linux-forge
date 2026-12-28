#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-flare.conf
UUID=bad-flare /mnt/flare ext4 invalid_opt 0 0
EOF
