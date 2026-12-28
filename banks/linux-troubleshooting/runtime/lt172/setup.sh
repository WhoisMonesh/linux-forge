#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-hook.conf
# Data mount for hook
UUID=bad-hook /mnt/hook ext4 invalid_opt 0 0
EOF
