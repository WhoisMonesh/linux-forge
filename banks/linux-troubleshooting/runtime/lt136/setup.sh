#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-blob.conf
# Data mount for blob
UUID=bad-blob /mnt/blob ext4 invalid_opt 0 0
EOF
