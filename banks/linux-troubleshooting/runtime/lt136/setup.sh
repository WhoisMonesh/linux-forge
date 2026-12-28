#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-bridge.conf
UUID=bad-bridge /mnt/bridge ext4 invalid_opt 0 0
EOF
