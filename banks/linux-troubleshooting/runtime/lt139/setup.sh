#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cipher.conf
UUID=bad-cipher /mnt/cipher ext4 invalid_opt 0 0
EOF
