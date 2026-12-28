#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-carbon.conf
UUID=bad-carbon /mnt/carbon ext4 invalid_opt 0 0
EOF
