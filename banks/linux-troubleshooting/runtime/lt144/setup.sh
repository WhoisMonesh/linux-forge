#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-chat.conf
# Data mount for chat
UUID=bad-chat /mnt/chat ext4 invalid_opt 0 0
EOF
