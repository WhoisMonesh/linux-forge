#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-meta.conf
# Data mount for meta
UUID=bad-meta /mnt/meta ext4 invalid_opt 0 0
EOF
