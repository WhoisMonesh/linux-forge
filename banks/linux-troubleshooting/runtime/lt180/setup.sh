#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-onyx.conf
UUID=bad-onyx /mnt/onyx ext4 invalid_opt 0 0
EOF
