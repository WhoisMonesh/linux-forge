#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-jet.conf
UUID=bad-jet /mnt/jet ext4 invalid_opt 0 0
EOF
