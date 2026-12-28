#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-adm.conf
# Data mount for adm
UUID=bad-adm /mnt/adm ext4 invalid_opt 0 0
EOF
