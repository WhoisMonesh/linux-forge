#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-beta.conf
UUID=bad-beta /mnt/beta ext4 invalid_opt 0 0
EOF
