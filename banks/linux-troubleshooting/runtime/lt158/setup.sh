#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-exp.conf
# Data mount for exp
UUID=bad-exp /mnt/exp ext4 invalid_opt 0 0
EOF
