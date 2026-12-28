#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-cli.conf
# Data mount for cli
UUID=bad-cli /mnt/cli ext4 invalid_opt 0 0
EOF
