#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cobalt.conf
UUID=bad-cobalt /mnt/cobalt ext4 invalid_opt 0 0
EOF
