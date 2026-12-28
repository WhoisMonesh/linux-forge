#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-app.conf
# Data mount for app
UUID=bad-app /mnt/app ext4 invalid_opt 0 0
EOF
