#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-docs.conf
# Data mount for docs
UUID=bad-docs /mnt/docs ext4 invalid_opt 0 0
EOF
