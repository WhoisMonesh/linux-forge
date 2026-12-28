#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-matrix.conf
UUID=bad-matrix /mnt/matrix ext4 invalid_opt 0 0
EOF
