#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-file.conf
# Data mount for file
UUID=bad-file /mnt/file ext4 invalid_opt 0 0
EOF
