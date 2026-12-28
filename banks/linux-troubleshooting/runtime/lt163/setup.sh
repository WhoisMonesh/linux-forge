#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-flow.conf
# Data mount for flow
UUID=bad-flow /mnt/flow ext4 invalid_opt 0 0
EOF
