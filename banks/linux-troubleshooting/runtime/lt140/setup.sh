#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cloud.conf
UUID=bad-cloud /mnt/cloud ext4 invalid_opt 0 0
EOF
