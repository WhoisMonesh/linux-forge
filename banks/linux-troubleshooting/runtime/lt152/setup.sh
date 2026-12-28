#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-forge.conf
UUID=bad-forge /mnt/forge ext4 invalid_opt 0 0
EOF
