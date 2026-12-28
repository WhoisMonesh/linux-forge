#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-falcon.conf
UUID=bad-falcon /mnt/falcon ext4 invalid_opt 0 0
EOF
