#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-auth.conf
# Data mount for auth
UUID=bad-auth /mnt/auth ext4 invalid_opt 0 0
EOF
