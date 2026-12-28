#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-granite.conf
UUID=bad-granite /mnt/granite ext4 invalid_opt 0 0
EOF
