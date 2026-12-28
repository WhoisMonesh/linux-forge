#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-mesh.conf
UUID=bad-mesh /mnt/mesh ext4 invalid_opt 0 0
EOF
