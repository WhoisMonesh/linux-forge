#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-git.conf
# Data mount for git
UUID=bad-git /mnt/git ext4 invalid_opt 0 0
EOF
