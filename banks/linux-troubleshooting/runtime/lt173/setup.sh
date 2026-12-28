#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-hr.conf
# Data mount for hr
UUID=bad-hr /mnt/hr ext4 invalid_opt 0 0
EOF
